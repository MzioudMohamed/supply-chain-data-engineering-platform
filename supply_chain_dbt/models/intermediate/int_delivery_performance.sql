
{{ config(materialized='view') }}

SELECT
    order_item_id,
    order_id,

    days_for_shipping_real,
    days_for_shipment_scheduled,
    delivery_status,

    CASE
        WHEN delivery_status = 'Shipping canceled' THEN 1
        ELSE 0
    END AS is_cancelled,

    CASE
        WHEN delivery_status IN (
            'Advance shipping',
            'Shipping on time',
            'Late delivery'
        ) THEN 1
        ELSE 0
    END AS is_delivered,

    CASE
        WHEN delivery_status = 'Late delivery' THEN 1
        ELSE 0
    END AS is_late_delivery,

    CASE
        WHEN delivery_status IN (
            'Advance shipping',
            'Shipping on time',
            'Late delivery'
        )
        THEN GREATEST(
            days_for_shipping_real - days_for_shipment_scheduled,
            0
        )
        ELSE NULL
    END AS delivery_delay_days

FROM {{ ref('fct_order_items') }}
