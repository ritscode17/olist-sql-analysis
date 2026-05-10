-- Business question: Does payment method affect how much customers spend?
SELECT
    p.payment_type,
    COUNT(DISTINCT p.order_id)                      AS orders,
    ROUND(AVG(p.payment_value)::NUMERIC, 2)         AS avg_order_value,
    ROUND(MIN(p.payment_value)::NUMERIC, 2)         AS min_value,
    ROUND(MAX(p.payment_value)::NUMERIC, 2)         AS max_value,
    ROUND(AVG(p.payment_installments)::NUMERIC, 1)  AS avg_installments
FROM olist_order_payments_dataset p
JOIN olist_orders_dataset o USING (order_id)
WHERE o.order_status = 'delivered'
GROUP BY p.payment_type
ORDER BY orders DESC;