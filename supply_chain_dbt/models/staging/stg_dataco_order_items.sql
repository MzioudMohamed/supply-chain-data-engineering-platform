{{ config(materialized='view') }}

SELECT
    order_item_id,
    order_id,
    order_date,
    shipping_date,

    customer_id,
    customer_segment,
    customer_country,

    product_card_id,
    product_name,
    category_id,
    category_name,
    department_id,
    department_name,

    order_item_quantity,
    order_item_product_price,
    order_item_discount,
    order_item_discount_rate,
    order_item_total,
    sales,
    benefit_per_order,
    order_profit_per_order,
    order_item_profit_ratio,

    days_for_shipping_real,
    days_for_shipment_scheduled,
    delivery_status,
    late_delivery_risk,
    is_late_calculated,

    shipping_mode,
    order_status,
    type,
    market,
    order_region,
    order_country,

    source_system,
    ingested_at,
    batch_id

FROM {{ source('dataco', 'dataco_order_items') }}