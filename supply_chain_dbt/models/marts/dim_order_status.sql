
{{ config(materialized='table') }}

SELECT
    order_status,

    CASE
        WHEN order_status IN ('COMPLETE', 'CLOSED')
            THEN 'Completed'
        WHEN order_status IN ('CANCELED', 'SUSPECTED_FRAUD')
            THEN 'Canceled or Fraud'
        WHEN order_status IN ('PENDING', 'PENDING_PAYMENT', 'PAYMENT_REVIEW')
            THEN 'Pending'
        WHEN order_status IN ('PROCESSING', 'ON_HOLD')
            THEN 'In Progress'
        ELSE 'Other'
    END AS order_status_category

FROM {{ ref('stg_dataco_order_items') }}

GROUP BY order_status
