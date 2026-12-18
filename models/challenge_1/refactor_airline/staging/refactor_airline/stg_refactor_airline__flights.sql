with 

source as (

    select * from {{ source('refactor_airline', 'flights') }}

),

renamed as (

    select
        flight_id,
        flight_date

    from source

)

select * from renamed