
{{ config(materialized='table') }}

SELECT
    product_card_id,
    product_name,
    order_item_product_price,

    category_id,
    category_name,

    department_id,
    department_name

FROM {{ ref('stg_dataco_order_items') }}

GROUP BY
    product_card_id,
    product_name,
    order_item_product_price,
    category_id,
    category_name,
    department_id,
    department_name
