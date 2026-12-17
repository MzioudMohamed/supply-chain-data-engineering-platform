
{{ config(materialized='table') }}

SELECT
    order_item_id,
    order_id,

    CAST(date_format(order_date, 'yyyyMMdd') AS INT) AS order_date_key,
    CAST(date_format(shipping_date, 'yyyyMMdd') AS INT) AS shipping_date_key,

    customer_id,
    product_card_id,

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

    market,
    order_region,
    order_country,
    customer_segment,
    customer_country,

    source_system,
    ingested_at,
    batch_id

FROM {{ ref('stg_dataco_order_items') }}
