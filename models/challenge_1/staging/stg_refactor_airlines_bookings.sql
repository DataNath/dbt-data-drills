with source as (
    select * from {{ source('dbt_xfelix_project', 'bookings') }}
),

stg_refactor_airlines_bookings as (
    select
        booking_id::varchar as booking_id,
        booking_price,
        flight_id_list.value::varchar as flight_id,
        frequent_flyer_id 
    from source,
        lateral flatten(input => TRY_PARSE_JSON(source.flight_ids)) as flight_id_list
)

select * from stg_refactor_airlines_bookings