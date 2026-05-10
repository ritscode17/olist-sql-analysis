-- Business question: Do 20% of customers drive 80% of revenue?
WITH customer_spend AS (
    SELECT
        c.customer_unique_id,
        SUM(p.payment_value) AS total_spend
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c         USING (customer_id)
    JOIN olist_order_payments_dataset p    USING (order_id)
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),
ranked AS (
    SELECT
        customer_unique_id,
        total_spend,
        NTILE(10) OVER (ORDER BY total_spend DESC) AS spend_decile
    FROM customer_spend
)
SELECT
    spend_decile,
    COUNT(*)                                              AS customers,
    ROUND(SUM(total_spend)::NUMERIC, 2)                  AS revenue_brl,
    ROUND((SUM(total_spend) * 100.0 /
        SUM(SUM(total_spend)) OVER ())::NUMERIC, 2)      AS revenue_share_pct,
    ROUND((SUM(SUM(total_spend)) OVER
        (ORDER BY spend_decile) * 100.0 /
        SUM(SUM(total_spend)) OVER ())::NUMERIC, 2)      AS cumulative_pct
FROM ranked
GROUP BY spend_decile
ORDER BY spend_decile;