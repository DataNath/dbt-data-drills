with int_customer_flights as(
    select * from {{ ref('int_refactor_airlines_customer_flights') }}
),

int_agg_customer_flights as (
    select 
        customer_id,
        frequent_flyer_id,
        year_of_flight,
        sum(loyalty_spend) as total_loyalty_spend,
        count(flight_id) as total_flights,
        sum(mileage) as total_mileage
    from int_customer_flights
    group by all
)

select * from int_agg_customer_flights