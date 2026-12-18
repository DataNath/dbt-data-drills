with 

source as (

    select * from {{ source('airline_raw', 'flights') }}

),

renamed as (

    select 
    flight_id,
    to_date(flight_date, 'DD/MM/YYYY') as flight_date, 
    mileage

    from source

)

select * from renamed