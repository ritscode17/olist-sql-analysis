-- Business question: Is Olist acquiring new customers or re-selling to existing ones?
WITH first_order AS (
    SELECT
        c.customer_unique_id,
        DATE_TRUNC('month',
            MIN(o.order_purchase_timestamp))::DATE AS first_order_month
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c USING (customer_id)
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),
all_orders AS (
    SELECT
        c.customer_unique_id,
        DATE_TRUNC('month',
            o.order_purchase_timestamp)::DATE      AS order_month
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c USING (customer_id)
    WHERE o.order_status = 'delivered'
      AND o.order_purchase_timestamp < '2018-09-01'
)
SELECT
    ao.order_month,
    COUNT(CASE WHEN ao.order_month = fo.first_order_month
               THEN 1 END)               AS new_customers,
    COUNT(CASE WHEN ao.order_month > fo.first_order_month
               THEN 1 END)               AS returning_customers,
    COUNT(DISTINCT ao.customer_unique_id) AS total_active_customers
FROM all_orders ao
JOIN first_order fo USING (customer_unique_id)
GROUP BY ao.order_month
ORDER BY ao.order_month;