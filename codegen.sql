{{ codegen.generate_model_yaml(
    model_names=[
        'stg_refactor_airline__bookings',
        'stg_refactor_airline__customers',
        'stg_refactor_airline__flights'
    ],
    upstream_descriptions=True
) }}