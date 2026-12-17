
{{ config(materialized='table') }}

WITH product_performance AS (

    SELECT
        f.product_card_id,
        p.product_name,
        p.category_id,
        p.category_name,
        p.department_id,
        p.department_name,

        COUNT(DISTINCT f.order_id) AS total_orders,

        COUNT(*) AS total_order_items,

        SUM(f.order_item_quantity) AS total_quantity_sold,

        ROUND(SUM(f.order_item_total), 2) AS total_sales,

        ROUND(
            SUM(
                f.order_item_total * f.order_item_profit_ratio
            ),
            2
        ) AS estimated_product_profit,

        ROUND(
            AVG(f.order_item_product_price),
            2
        ) AS average_product_price

    FROM {{ ref('fct_order_items') }} f

    INNER JOIN {{ ref('dim_product') }} p
        ON f.product_card_id = p.product_card_id

    WHERE f.order_status IN ('COMPLETE', 'CLOSED')

    GROUP BY
        f.product_card_id,
        p.product_name,
        p.category_id,
        p.category_name,
        p.department_id,
        p.department_name
)

SELECT
    *,

    DENSE_RANK() OVER (
        ORDER BY total_sales DESC
    ) AS sales_rank,

    DENSE_RANK() OVER (
        ORDER BY estimated_product_profit DESC
    ) AS profitability_rank

FROM product_performance
