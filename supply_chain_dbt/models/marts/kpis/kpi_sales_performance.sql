
{{ config(materialized='table') }}

WITH order_level AS (

    SELECT
        order_id,

        MAX(order_status) AS order_status,

        SUM(order_item_total) AS order_revenue,

        MAX(order_profit_per_order) AS order_profit

    FROM {{ ref('fct_order_items') }}
    GROUP BY order_id
),

completed_orders AS (

    SELECT *
    FROM order_level
    WHERE order_status IN ('COMPLETE', 'CLOSED')

)

SELECT
    COUNT(*) AS total_completed_orders,

    ROUND(SUM(order_revenue), 2) AS total_sales,

    ROUND(SUM(order_profit), 2) AS total_profit,

    ROUND(
        100.0 * SUM(order_profit)
        / NULLIF(SUM(order_revenue), 0),
        2
    ) AS profit_margin_percentage,

    ROUND(
        AVG(order_revenue),
        2
    ) AS average_order_value

FROM completed_orders
