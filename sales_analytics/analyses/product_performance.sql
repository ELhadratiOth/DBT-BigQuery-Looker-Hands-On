SELECT
    product_name,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(amount) AS total_revenue,
    AVG(amount) AS average_order_value,
    SUM(discount) AS total_discount_given,
    ROUND(AVG(discount), 2) AS avg_discount
FROM {{ ref('stg_sales') }}
GROUP BY product_name
ORDER BY total_revenue DESC
