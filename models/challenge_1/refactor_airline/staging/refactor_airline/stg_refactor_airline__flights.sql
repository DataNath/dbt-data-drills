with 

source as (

    select * from {{ source('refactor_airline', 'flights') }}

),

renamed as (

    select
        flight_id,
        to_date(flight_date, 'DD/MM/YYYY'),
        year(to_date(flight_date, 'DD/MM/YYYY')) as loyalty_year

    from source

)

select * from renamed