with source as (
    select * from {{ source ("Prep_air","bookings")}}
),

renamed as (
    select
        booking_id,
        flight_ids,
        booking_price as price,
        frequent_flyer_id as rewards_id 
    
    from source
)

select * from source