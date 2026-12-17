
{{ config(materialized='table') }}

SELECT
    COUNT(*) AS total_order_items,

    SUM(is_delivered) AS total_delivered_items,

    SUM(is_late_delivery) AS total_late_delivered_items,

    SUM(
        CASE
            WHEN is_delivered = 1
             AND is_late_delivery = 0
            THEN 1
            ELSE 0
        END
    ) AS total_on_time_delivered_items,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN is_delivered = 1
                 AND is_late_delivery = 0
                THEN 1
                ELSE 0
            END
        ) / NULLIF(SUM(is_delivered), 0),
        2
    ) AS on_time_delivery_rate,

    ROUND(
        100.0 * SUM(is_late_delivery)
        / NULLIF(SUM(is_delivered), 0),
        2
    ) AS late_delivery_rate,

    ROUND(
        AVG(delivery_delay_days),
        2
    ) AS average_delivery_delay_days

FROM {{ ref('int_delivery_performance') }}
