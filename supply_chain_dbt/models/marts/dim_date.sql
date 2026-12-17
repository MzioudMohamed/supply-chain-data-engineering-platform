
{{ config(materialized='table') }}

WITH date_range AS (

    SELECT
        explode(
            sequence(
                to_date(min(order_date)),
                to_date(max(shipping_date)),
                interval 1 day
            )
        ) AS date_day

    FROM {{ ref('stg_dataco_order_items') }}

)

SELECT
    CAST(date_format(date_day, 'yyyyMMdd') AS INT) AS date_key,
    date_day AS full_date,

    day(date_day) AS day_number,
    dayofweek(date_day) AS day_of_week,
    date_format(date_day, 'EEEE') AS day_name,

    weekofyear(date_day) AS week_of_year,
    month(date_day) AS month_number,
    date_format(date_day, 'MMMM') AS month_name,

    quarter(date_day) AS quarter_number,
    year(date_day) AS year_number,

    CASE
        WHEN dayofweek(date_day) IN (1, 7) THEN TRUE
        ELSE FALSE
    END AS is_weekend

FROM date_range
