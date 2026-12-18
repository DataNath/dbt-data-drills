{{ codegen.generate_source(
    database_name='raw',
    schema_name='airline_raw',
    table_names=['bookings', 'customers', 'flights'],
    generate_columns=True,
    include_database=True,
    include_schema=True,
    include_descriptions=True
) }}