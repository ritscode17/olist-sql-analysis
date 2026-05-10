-- Business question: Does late delivery actually hurt customer satisfaction?
-- Method: bucket orders by how many days late/early, average review score per bucket
SELECT
    CASE
        WHEN delay_days <= -7             THEN '7+ days early'
        WHEN delay_days BETWEEN -7 AND -1 THEN '1-7 days early'
        WHEN delay_days = 0               THEN 'On time'
        WHEN delay_days BETWEEN 1 AND 3   THEN '1-3 days late'
        WHEN delay_days BETWEEN 4 AND 7   THEN '4-7 days late'
        WHEN delay_days > 7               THEN '7+ days late'
    END                                                   AS delivery_bucket,
    COUNT(*)                                              AS orders,
    ROUND(AVG(review_score)::NUMERIC, 2)                 AS avg_review_score
FROM (
    SELECT
        r.review_score,
        EXTRACT(EPOCH FROM
            order_delivered_customer_date
            - order_estimated_delivery_date
        )::INT / 86400                                    AS delay_days
    FROM olist_orders_dataset o
    JOIN olist_order_reviews_dataset r USING (order_id)
    WHERE o.order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
      AND r.review_score IS NOT NULL
) t
GROUP BY delivery_bucket
ORDER BY MIN(delay_days);