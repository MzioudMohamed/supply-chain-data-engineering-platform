
{{ config(materialized='table') }}

SELECT
    f.shipping_mode,

    COUNT(*) AS total_order_items,

    SUM(d.is_delivered) AS total_delivered_items,

    SUM(d.is_cancelled) AS total_cancelled_items,

    SUM(d.is_late_delivery) AS total_late_delivered_items,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN d.is_delivered = 1
                 AND d.is_late_delivery = 0
                THEN 1
                ELSE 0
            END
        ) / NULLIF(SUM(d.is_delivered), 0),
        2
    ) AS on_time_delivery_rate,

    ROUND(
        100.0 * SUM(d.is_late_delivery)
        / NULLIF(SUM(d.is_delivered), 0),
        2
    ) AS late_delivery_rate,

    ROUND(
        AVG(d.delivery_delay_days),
        2
    ) AS average_delivery_delay_days

FROM {{ ref('fct_order_items') }} f

INNER JOIN {{ ref('int_delivery_performance') }} d
    ON f.order_item_id = d.order_item_id

GROUP BY f.shipping_mode
