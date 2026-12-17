
{{ config(materialized='table') }}

SELECT
    market,

    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,

    MIN(order_country) AS representative_country

FROM {{ ref('stg_dataco_order_items') }}

GROUP BY market
