with int_loyalty_spend as (
    select * from {{ ref('stg_prep_air__bookings') }}
),

stg_prep_air__customers as (
    select * from {{ ref('stg_prep_air__customers') }}
),

stg_prep_air__flights as (
    select * from {{ ref('stg_prep_air__flights') }}
)



select 
    subquery.*,
        flights.flight_date,
        flights.mileage,
        customers.customer_id,
        customers.customer_name,
        case
            when rank() over (partition by booking_id order by flight_date asc) = 1
                then booking_price
        end as loyalty_spend
    from (
        select
            booking_id,
            flatten.value::int as flight_id,
            booking_price,
            frequent_flyer_id
        from {{ source('Prep_air', 'bookings') }},
            lateral flatten(input => try_parse_json(flight_ids)) flatten
    ) subquery
    left join {{ source('Prep_air', 'flights') }} as flights
        on subquery.flight_id = flights.flight_id
    left join {{ source('Prep_air', 'customers') }} as customers
        on subquery.frequent_flyer_id = customers.frequent_flyer_id

