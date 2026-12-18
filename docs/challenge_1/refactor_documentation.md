# Airline Loyalty Query — Refactoring Approach

## Objective

Refactor the legacy airline loyalty query into a modular, maintainable, documented, and tested dbt project while preserving its original business results.

## Data preparation

The original CSV files were loaded into Snowflake using dbt seeds. The seeded tables were copied into a dedicated raw schema to separate source data from transformed models. Row counts were validated before configuring dbt sources.

## Transformation architecture

**Staging:** Three models standardize customers, bookings, and flights. Flight dates are converted to the DATE data type while retaining the original date string for legacy compatibility.

**Intermediate:** Three models flatten booking flight IDs, enrich booking-flight records with customer and flight information, allocate loyalty spend, and aggregate annual customer activity.

**Mart:** The final fact table assigns annual loyalty statuses using the original mileage, spending, and flight-count thresholds.

## Materialization strategy

Staging and intermediate models use views to avoid unnecessary data storage. The final loyalty mart uses a table to provide readily available business-facing results without recalculating the entire pipeline on every query.

## Data quality and validation

Data tests verify uniqueness, non-null identifiers, referential integrity, composite grain, and accepted loyalty statuses.

A custom regression test using dbt Audit Helper compares the legacy and refactored outputs. No differences were detected in the executed comparison.

## Macros and packages

dbt Codegen was used to generate source YAML. dbt Utils provides composite uniqueness tests, while Audit Helper supports regression testing.

No custom transformation macro was introduced because the current transformation logic is not repeated across multiple models.

## Potential improvements

Two potential issues were identified in the legacy spending allocation logic:

- Ranking flight dates stored as strings may produce a different order from chronological sorting.
- The RANK function may allocate booking spend more than once when multiple flights share the earliest date.

Both behaviors were preserved for compatibility. Correcting them should be considered separately, following business requirements validation.

The source configuration currently references a personal raw schema and would require environment-specific configuration for a shared production deployment.

## Conclusion

The refactoring separates distinct transformation responsibilities, establishes model dependencies, and improves maintainability through documentation and repeatable data tests.