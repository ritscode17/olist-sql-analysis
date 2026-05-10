-- Business question: Which sellers consistently fail to deliver on time?
-- Filter: sellers with 50+ orders only (ignore small sample sizes)
SELECT
    i.seller_id,
    s.seller_state,
    COUNT(DISTINCT o.order_id)                            AS total_orders,
    COUNT(CASE WHEN
        order_delivered_customer_date > order_estimated_delivery_date
        THEN 1 END)                                       AS late_deliveries,
    ROUND((COUNT(CASE WHEN
        order_delivered_customer_date > order_estimated_delivery_date
        THEN 1 END) * 100.0 / COUNT(*))::NUMERIC, 2)     AS late_rate_pct,
    ROUND(AVG(r.review_score)::NUMERIC, 2)               AS avg_review_score
FROM olist_order_items_dataset i
JOIN olist_orders_dataset o          USING (order_id)
JOIN olist_sellers_dataset s         USING (seller_id)
LEFT JOIN olist_order_reviews_dataset r USING (order_id)
WHERE o.order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
GROUP BY i.seller_id, s.seller_state
HAVING COUNT(DISTINCT o.order_id) >= 50
ORDER BY late_rate_pct DESC
LIMIT 15;