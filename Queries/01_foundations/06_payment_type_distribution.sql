-- Business question: How do customers prefer to pay?
SELECT
    p.payment_type,
    COUNT(DISTINCT p.order_id)                            AS orders,
    ROUND((COUNT(DISTINCT p.order_id) * 100.0 /
        SUM(COUNT(DISTINCT p.order_id)) OVER ())::NUMERIC, 2) AS pct_of_total,
    ROUND(SUM(p.payment_value)::NUMERIC, 2)               AS total_value
FROM olist_order_payments_dataset p
JOIN olist_orders_dataset o USING (order_id)
WHERE o.order_status = 'delivered'
GROUP BY p.payment_type
ORDER BY orders DESC;