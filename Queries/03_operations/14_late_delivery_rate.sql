-- Business question: How often does Olist miss its own delivery estimates?
SELECT
    COUNT(*)                                              AS total_delivered,
    COUNT(CASE WHEN order_delivered_customer_date
                    > order_estimated_delivery_date
               THEN 1 END)                               AS late_deliveries,
    ROUND((COUNT(CASE WHEN order_delivered_customer_date
                        > order_estimated_delivery_date
                   THEN 1 END) * 100.0 / COUNT(*))::NUMERIC, 2) AS late_rate_pct,
    ROUND(AVG(CASE WHEN order_delivered_customer_date
                        > order_estimated_delivery_date
                   THEN EXTRACT(EPOCH FROM
                        order_delivered_customer_date
                        - order_estimated_delivery_date) / 86400
              END)::NUMERIC, 1)                          AS avg_days_late
FROM olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;