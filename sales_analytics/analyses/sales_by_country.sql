SELECT
    country,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(amount) AS total_revenue,
    AVG(amount) AS average_order_value,
    MAX(amount) AS max_order_value,
    MIN(amount) AS min_order_value
FROM {{ ref('stg_sales') }}
GROUP BY country
ORDER BY total_revenue DESC
