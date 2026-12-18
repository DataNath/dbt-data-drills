with 

source as (

    select * from {{ source('airline_raw', 'bookings') }}

),

renamed as (

    select 
    booking_id,
    flight_ids,
    round(booking_price *1.0/100, 2) as booking_price,
    frequent_flyer_id

    from source

)

select * from renamed