WITH booking_flights AS (

    SELECT *
    FROM {{ ref('int_airline__booking_flights') }}

),

flights AS (

    SELECT *
    FROM {{ ref('stg_airline__flights') }}

),

customers AS (

    SELECT *
    FROM {{ ref('stg_airline__customers') }}

)

SELECT
    bf.booking_id,
    bf.flight_id,
    bf.booking_price,
    bf.frequent_flyer_id,
    f.flight_date,
    f.mileage,
    c.customer_id,
    c.customer_name,
    CASE
        WHEN RANK() OVER (
            PARTITION BY bf.booking_id
            ORDER BY f.flight_date_raw ASC
        ) = 1
        THEN bf.booking_price
    END AS loyalty_spend
FROM booking_flights AS bf
LEFT JOIN flights AS f
    ON bf.flight_id = f.flight_id
LEFT JOIN customers AS c
    ON bf.frequent_flyer_id = c.frequent_flyer_id