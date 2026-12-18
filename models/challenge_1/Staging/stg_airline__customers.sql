WITH source_data AS (

    SELECT *
    FROM {{ source('airline', 'customers') }}

)

SELECT
    customer_id,
    frequent_flyer_id,
    customer_name
FROM source_data