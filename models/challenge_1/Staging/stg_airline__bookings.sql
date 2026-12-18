WITH source_data AS (

    SELECT *
    FROM {{ source('airline', 'bookings') }}

)

SELECT
    booking_id,
    frequent_flyer_id,
    booking_price,
    flight_ids
FROM source_data