SELECT
    order_id,
    country,
    product_name,
    amount,
    discount,
    (amount - discount) AS net_revenue,
    order_date,
    ROW_NUMBER() OVER (ORDER BY amount DESC) AS revenue_rank
FROM {{ ref('stg_sales') }}
WHERE amount > 0
ORDER BY amount DESC
LIMIT 100
