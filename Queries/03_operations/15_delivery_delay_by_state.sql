-- Business question: Which states suffer the worst delivery delays?
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id)                            AS orders,
    ROUND(AVG(
        EXTRACT(EPOCH FROM
            order_delivered_customer_date - order_purchase_timestamp
        ) / 86400
    )::NUMERIC, 1)                                        AS avg_days_to_deliver,
    ROUND(AVG(
        EXTRACT(EPOCH FROM
            order_estimated_delivery_date - order_purchase_timestamp
        ) / 86400
    )::NUMERIC, 1)                                        AS avg_estimated_days,
    ROUND((COUNT(CASE WHEN
        order_delivered_customer_date > order_estimated_delivery_date
        THEN 1 END) * 100.0 / COUNT(*))::NUMERIC, 2)     AS late_rate_pct
FROM olist_orders_dataset o
JOIN olist_customers_dataset c USING (customer_id)
WHERE o.order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY avg_days_to_deliver DESC;