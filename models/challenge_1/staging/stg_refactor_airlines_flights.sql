with source as (
    select * from {{ source('dbt_xfelix_project', 'flights') }}
),

stg_refactor_airlines_bookings as (
    select 
        flight_id::varchar as flight_id,
        date(flight_date, 'dd/mm/yyyy') as flight_date,
        mileage
    from source
)

select * from stg_refactor_airlines_bookings