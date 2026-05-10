-- Business question: What % of customers come back for a second order?
WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id)    AS order_count,
        SUM(p.payment_value)          AS total_spend
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c         USING (customer_id)
    JOIN olist_order_payments_dataset p    USING (order_id)
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*)                                          AS total_customers,
    COUNT(CASE WHEN order_count = 1  THEN 1 END)     AS one_time_buyers,
    COUNT(CASE WHEN order_count >= 2 THEN 1 END)     AS repeat_buyers,
    ROUND((COUNT(CASE WHEN order_count >= 2 THEN 1 END)
        * 100.0 / COUNT(*))::NUMERIC, 2)             AS repeat_rate_pct,
    ROUND(AVG(total_spend)::NUMERIC, 2)              AS avg_customer_ltv
FROM customer_orders;