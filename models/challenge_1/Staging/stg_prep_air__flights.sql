with source as (
    select * from {{ source ("Prep_air","flights")}}
),

renamed as (
    select 
     flight_id,
     flight_date,
     mileage as miles_traveled 
   from source
)

select * from source