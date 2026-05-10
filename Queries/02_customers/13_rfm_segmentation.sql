-- Business question: Which customers are Champions, At Risk, or Lost?
-- Method: Score each customer on Recency, Frequency, Monetary (1-5)
-- using NTILE window function, then map to named segments.
WITH base AS (
    SELECT
        c.customer_unique_id,
        MAX(o.order_purchase_timestamp)::DATE         AS last_order_date,
        CURRENT_DATE - MAX(o.order_purchase_timestamp)::DATE AS recency_days,
        COUNT(DISTINCT o.order_id)                    AS frequency,
        SUM(p.payment_value)                          AS monetary
    FROM olist_orders_dataset o
    JOIN olist_customers_dataset c         USING (customer_id)
    JOIN olist_order_payments_dataset p    USING (order_id)
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
),
scored AS (
    SELECT
        customer_unique_id,
        recency_days,
        frequency,
        ROUND(monetary::NUMERIC, 2)                   AS monetary,
        NTILE(5) OVER (ORDER BY recency_days DESC)    AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC)        AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC)         AS m_score
    FROM base
),
segmented AS (
    SELECT
        *,
        (r_score + f_score + m_score)                 AS rfm_total,
        CONCAT(r_score, f_score, m_score)             AS rfm_string,
        CASE
            WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4
                THEN 'Champions'
            WHEN r_score >= 3 AND f_score >= 3
                THEN 'Loyal Customers'
            WHEN r_score >= 4 AND f_score <= 2
                THEN 'Recent Customers'
            WHEN r_score >= 3 AND f_score <= 2 AND m_score >= 3
                THEN 'Potential Loyalists'
            WHEN r_score <= 2 AND f_score >= 3
                THEN 'At Risk'
            WHEN r_score <= 2 AND f_score <= 2 AND m_score >= 3
                THEN 'Cant Lose Them'
            WHEN r_score = 1 AND f_score <= 2
                THEN 'Hibernating'
            ELSE 'Others'
        END                                            AS segment
    FROM scored
)
SELECT
    segment,
    COUNT(*)                                           AS customers,
    ROUND((COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER ())::NUMERIC, 2)           AS pct_customers,
    ROUND(SUM(monetary)::NUMERIC, 2)                  AS total_revenue_brl,
    ROUND((SUM(monetary) * 100.0 /
        SUM(SUM(monetary)) OVER ())::NUMERIC, 2)      AS revenue_share_pct,
    ROUND(AVG(monetary)::NUMERIC, 2)                  AS avg_spend,
    ROUND(AVG(recency_days)::NUMERIC, 0)              AS avg_recency_days,
    ROUND(AVG(frequency)::NUMERIC, 2)                 AS avg_orders
FROM segmented
GROUP BY segment
ORDER BY total_revenue_brl DESC;