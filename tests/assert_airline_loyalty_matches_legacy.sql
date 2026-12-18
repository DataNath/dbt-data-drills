WITH comparison AS (

    {{ audit_helper.compare_and_classify_relation_rows(
        a_relation=ref('legacy_challenge_1'),
        b_relation=ref('fct_airline__customer_loyalty'),
        primary_key_columns=[
            'frequent_flyer_id',
            'customer_id',
            'loyalty_year'
        ],
        columns=[
            'frequent_flyer_id',
            'customer_id',
            'loyalty_year',
            'total_mileage',
            'total_loyalty_spend',
            'total_flights',
            'current_status'
        ]
    ) }}

)

SELECT *
FROM comparison
WHERE dbt_audit_row_status != 'identical'