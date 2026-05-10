-- Business question: Who are Olist's most valuable customers?
SELECT
    c.customer_unique_id,
    c.customer_state,
    COUNT(DISTINCT o.order_id)               AS total_orders,
    ROUND(SUM(p.payment_value)::NUMERIC, 2)  AS lifetime_spend_brl,
    ROUND(AVG(p.payment_value)::NUMERIC, 2)  AS avg_order_value,
    MIN(o.order_purchase_timestamp)::DATE    AS first_order,
    MAX(o.order_purchase_timestamp)::DATE    AS last_order
FROM olist_orders_dataset o
JOIN olist_customers_dataset c         USING (customer_id)
JOIN olist_order_payments_dataset p    USING (order_id)
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id, c.customer_state
ORDER BY lifetime_spend_brl DESC
LIMIT 20;