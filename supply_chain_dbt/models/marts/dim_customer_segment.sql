
{{ config(materialized='table') }}

SELECT DISTINCT
    customer_segment

FROM {{ ref('stg_dataco_order_items') }}

WHERE customer_segment IS NOT NULL
