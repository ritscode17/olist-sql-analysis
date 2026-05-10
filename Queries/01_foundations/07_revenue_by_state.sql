-- Business question: Which states drive the most revenue for Olist?
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id)                        AS orders,
    COUNT(DISTINCT c.customer_unique_id)              AS unique_customers,
    ROUND(SUM(p.payment_value)::NUMERIC, 2)           AS revenue_brl,
    ROUND(AVG(p.payment_value)::NUMERIC, 2)           AS avg_order_value,
    ROUND(
        (SUM(p.payment_value) * 100.0 /
        SUM(SUM(p.payment_value)) OVER ())::NUMERIC
    , 2)                                              AS revenue_share_pct
FROM olist_orders_dataset o
JOIN olist_customers_dataset c      USING (customer_id)
JOIN olist_order_payments_dataset p USING (order_id)
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY revenue_brl DESC
LIMIT 10;