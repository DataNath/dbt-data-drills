with 

source as (

    select * from {{ source('refactor_airline', 'customers') }}

),

renamed as (

    select
        customer_id,
        frequent_flyer_id

    from source

)

select * from renamed