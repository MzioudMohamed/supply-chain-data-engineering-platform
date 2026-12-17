
{{ config(materialized='table') }}

WITH order_level AS (

    SELECT
        order_id,

        MAX(
            CASE
                WHEN order_status IN ('COMPLETE', 'CLOSED')
                THEN 1 ELSE 0
            END
        ) AS is_completed,

        MAX(
            CASE
                WHEN order_status = 'CANCELED'
                THEN 1 ELSE 0
            END
        ) AS is_canceled,

        MAX(
            CASE
                WHEN order_status = 'SUSPECTED_FRAUD'
                THEN 1 ELSE 0
            END
        ) AS is_suspected_fraud

    FROM {{ ref('fct_order_items') }}
    GROUP BY order_id
)

SELECT
    COUNT(*) AS total_orders,

    SUM(is_completed) AS completed_orders,

    SUM(is_canceled) AS canceled_orders,

    SUM(is_suspected_fraud) AS suspected_fraud_orders,

    ROUND(
        100.0 * SUM(is_completed) / NULLIF(COUNT(*), 0),
        2
    ) AS order_completion_rate,

    ROUND(
        100.0 * SUM(is_canceled) / NULLIF(COUNT(*), 0),
        2
    ) AS cancellation_rate,

    ROUND(
        100.0 * SUM(is_suspected_fraud) / NULLIF(COUNT(*), 0),
        2
    ) AS suspected_fraud_rate

FROM order_level
