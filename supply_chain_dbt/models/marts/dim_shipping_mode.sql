
{{ config(materialized='table') }}

SELECT
    shipping_mode,

    CASE shipping_mode
        WHEN 'Same Day' THEN 1
        WHEN 'First Class' THEN 2
        WHEN 'Second Class' THEN 3
        WHEN 'Standard Class' THEN 4
        ELSE 99
    END AS shipping_mode_key,

    CASE
        WHEN shipping_mode = 'Same Day' THEN 'Express'
        WHEN shipping_mode = 'First Class' THEN 'Express'
        ELSE 'Standard'
    END AS shipping_category

FROM {{ ref('stg_dataco_order_items') }}

GROUP BY shipping_mode
