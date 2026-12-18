with int_loyalty_spend as (
    select * from {{ ref('stg_prep_air__bookings') }}
),

stg_prep_air__customers as (
    select * from {{ ref('stg_prep_air__customers') }}
),

stg_prep_air__flights as (
    select * from {{ ref('stg_prep_air__flights') }}
)



select * from int_loyalty_spend
