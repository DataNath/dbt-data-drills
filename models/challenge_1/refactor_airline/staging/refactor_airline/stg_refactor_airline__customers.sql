with 

source as (

    select * from {{ source('refactor_airline', 'customers') }}

),

renamed as (

    select
        customer_id,
        frequent_flyer_id,
        customer_name

    from source

)

select * from renamed