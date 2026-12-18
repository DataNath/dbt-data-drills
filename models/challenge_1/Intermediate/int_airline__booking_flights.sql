WITH bookings AS (

    SELECT *
    FROM {{ ref('stg_airline__bookings') }}

)

SELECT
    booking_id,
    flattened.value::INT AS flight_id,
    booking_price,
    frequent_flyer_id
FROM bookings,
LATERAL FLATTEN(
    INPUT => TRY_PARSE_JSON(flight_ids)
) flattened