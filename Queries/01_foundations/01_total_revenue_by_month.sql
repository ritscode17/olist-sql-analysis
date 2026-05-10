-- Business question: How has Olist's revenue changed month over month?
-- Filter: delivered orders only. Capped at Aug 2018.
SELECT
    DATE_TRUNC('month', order_purchase_timestamp)::DATE AS month,
    COUNT(DISTINCT o.order_id)                          AS orders,
    ROUND(SUM(p.payment_value)::NUMERIC, 2)             AS revenue_brl,
    ROUND(AVG(p.payment_value)::NUMERIC, 2)             AS avg_order_value
FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p USING (order_id)
WHERE o.order_status = 'delivered'
  AND order_purchase_timestamp < '2018-09-01'
GROUP BY 1
ORDER BY 1;