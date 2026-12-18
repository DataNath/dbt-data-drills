WITH source_data AS (

    SELECT *
    FROM {{ source('airline', 'flights') }}

)

SELECT
    flight_id,
    flight_date AS flight_date_raw,
    TO_DATE(flight_date, 'DD/MM/YYYY') AS flight_date,
    mileage
FROM source_data