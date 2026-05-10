-- Business question: Which product categories drive the most revenue?
SELECT
    COALESCE(t.product_category_name_english,
             p.product_category_name, 'Unknown')   AS category,
    COUNT(DISTINCT o.order_id)                     AS orders,
    ROUND(SUM(i.price)::NUMERIC, 2)                AS revenue_brl,
    ROUND(AVG(i.price)::NUMERIC, 2)                AS avg_item_price,
    ROUND(
        (SUM(i.price) * 100.0 /
        SUM(SUM(i.price)) OVER ())::NUMERIC
    , 2)                                           AS revenue_share_pct
FROM olist_order_items_dataset i
JOIN olist_orders_dataset o   USING (order_id)
JOIN olist_products_dataset p USING (product_id)
LEFT JOIN product_category_name_translation t
       ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY revenue_brl DESC
LIMIT 10;