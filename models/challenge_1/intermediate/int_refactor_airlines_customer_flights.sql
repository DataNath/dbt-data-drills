with stg_customers as (
    select * from {{ ref('stg_refactor_airlines_customers') }}
),

stg_bookings as (
    select * from {{ ref('stg_refactor_airlines_bookings') }}
),

stg_flights as (
    select * from {{ ref('stg_refactor_airlines_flights') }}
),

int_customer_flights as (
    select 
        c.customer_id,
        c.frequent_flyer_id,
        year(f.flight_date) as year_of_flight,
        f.flight_id,
        f.mileage,
         CASE WHEN RANK() OVER (partition by b.booking_id ORDER BY f.flight_date ASC) = 1 THEN b.booking_price END AS loyalty_spend
    from stg_bookings b
    left join stg_customers c
    on c.frequent_flyer_id = b.frequent_flyer_id
    left join stg_flights f
    on f.flight_id = b.flight_id
)

select * from int_customer_flights