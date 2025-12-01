SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    FORMAT_DATE('%Y-%m', order_date) AS year_month,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(amount) AS total_revenue,
    AVG(amount) AS avg_order_value,
    COUNT(DISTINCT country) AS countries_sold_to
FROM {{ ref('stg_sales') }}
GROUP BY year, month, year_month
ORDER BY year DESC, month DESC
