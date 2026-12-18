{{ codegen.generate_model_yaml(
    model_names = ['stg_refactor_airlines_flights', 'stg_refactor_airlines_customers', 'stg_refactor_airlines_bookings' ],
    upstream_descriptions=true,
    include_data_types=false
) }}