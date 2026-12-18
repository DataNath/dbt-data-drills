with 

source as (

    select * from {{ source('refactor_airline', 'bookings') }}

),

renamed as (

    select 
        booking_id,
        flight_ids,
        frequent_flyer_id


    from source

)

select * from renamed