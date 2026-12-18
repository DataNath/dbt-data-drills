WITH customer_flights AS (

    SELECT *
    FROM {{ ref('int_airline__customer_flights') }}

)

SELECT
    frequent_flyer_id,
    customer_id,
    YEAR(flight_date) AS loyalty_year,
    SUM(mileage) AS total_mileage,
    SUM(loyalty_spend) AS total_loyalty_spend,
    COUNT(flight_id) AS total_flights
FROM customer_flights
GROUP BY
    frequent_flyer_id,
    customer_id,
    YEAR(flight_date)