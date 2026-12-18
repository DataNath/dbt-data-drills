with source as (
    select * from {{ source('dbt_xfelix_project', 'customers') }}
),

stg_refactor_airlines_customers as (
    select
        customer_id::varchar as customer_id,
        frequent_flyer_id
    from source
)

select * from stg_refactor_airlines_customers