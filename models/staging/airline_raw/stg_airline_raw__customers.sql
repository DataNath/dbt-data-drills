with 

source as (

    select * from {{ source('airline_raw', 'customers') }}

),

renamed as (

    select 
    customer_id,
    frequent_flyer_id,
    customer_name

    from source

)

select * from renamed