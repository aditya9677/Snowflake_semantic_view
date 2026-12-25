# Snowflake Semantic Views — Examples

Practical examples for building and using **Snowflake Semantic Views**: governed metrics and dimensions defined once in Snowflake, then consumed by BI tools like Tableau and by Cortex Analyst agents.

## What's inside

- `sql/01_create_semantic_view.sql` — create a semantic view over fact/dimension tables with relationships, dimensions and metrics
- `sql/02_query_semantic_view.sql` — query metrics with the `SEMANTIC_VIEW()` clause
- `sql/03_describe_and_inspect.sql` — list metrics/dimensions of an existing semantic view
- `docs/tableau_integration.md` — connect Tableau to a semantic view (Custom SQL and TDS export)

## Why semantic views?

KPI logic usually gets copied into every dashboard and report. A semantic view keeps **one governed definition** in Snowflake — the same metric definition powers Tableau, Power BI, Cortex Analyst and SQL clients, so numbers match everywhere.

## Quick start

1. Run `sql/01_create_semantic_view.sql` in Snowsight (adjust database/schema/table names).
2. Query it with `sql/02_query_semantic_view.sql`.
3. Connect Tableau using the steps in `docs/tableau_integration.md`.

> All examples use sample data and generic table names. No production data or credentials are included.

## Contributing

Issues and pull requests are welcome. If you use semantic views differently, open an issue and share your pattern.
