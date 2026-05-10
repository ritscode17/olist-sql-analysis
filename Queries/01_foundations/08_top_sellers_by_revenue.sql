-- Business question: Which sellers generate the most revenue for Olist?
SELECT
    s.seller_id,
    s.seller_state,
    s.seller_city,
    COUNT(DISTINCT i.order_id)               AS orders_fulfilled,
    COUNT(i.order_item_id)                   AS items_sold,
    ROUND(SUM(i.price)::NUMERIC, 2)          AS gross_revenue_brl,
    ROUND(AVG(i.price)::NUMERIC, 2)          AS avg_item_price
FROM olist_order_items_dataset i
JOIN olist_orders_dataset o  USING (order_id)
JOIN olist_sellers_dataset s USING (seller_id)
WHERE o.order_status = 'delivered'
GROUP BY s.seller_id, s.seller_state, s.seller_city
ORDER BY gross_revenue_brl DESC
LIMIT 10;