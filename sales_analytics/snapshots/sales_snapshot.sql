{% snapshot sales_snapshot %}
  {{
    config(
      target_schema='snapshots',
      unique_key='order_id',
      strategy='timestamp',
      updated_at='order_date',
    )
  }}

  SELECT
    order_id,
    product_name,
    amount,
    country,
    order_date,
    discount
  FROM {{ source('dataset', 'raw_sales') }}

{% endsnapshot %}
