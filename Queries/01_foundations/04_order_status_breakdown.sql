-- Business question: What % of orders actually reach customers?
SELECT
    order_status,
    COUNT(*)                                             AS count,
    ROUND((COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER ())::NUMERIC, 2)             AS pct_of_total
FROM olist_orders_dataset
GROUP BY order_status
ORDER BY count DESC;