# Connecting Tableau to a Snowflake Semantic View

Two ways to build a Tableau dashboard directly on governed semantic-view metrics.

## Option 1 — Custom SQL (direct connection)

1. In Tableau, connect to Snowflake as usual.
2. On the data source page, double-click **New Custom SQL**.
3. Paste a semantic-view query:

```sql
SELECT * FROM SEMANTIC_VIEW(
  my_db.my_schema.sv_care_gaps
  METRICS care_gap.open_gap_count,
          care_gap.gap_closure_rate,
          care_gap.avg_days_to_gap_closure
  DIMENSIONS measure.measure_cd,
             member.risk_tier_cd
)
```

4. Build worksheets from the returned fields. KPI logic stays in Snowflake.

Notes:
- Each semantic view becomes its own Tableau data source. Multiple views can be used in one dashboard, but they are not joined together.
- A single global filter across several data sources needs a filter relationship set up in Tableau Desktop and published, or the dimension included in each Custom SQL query.

## Option 2 — Export a Tableau data source (.tds)

Snowflake can export a semantic view as a Tableau data source file:

```sql
SELECT SYSTEM$EXPORT_TDS_FROM_SEMANTIC_VIEW('my_db.my_schema.sv_care_gaps');
```

Open the generated `.tds` in Tableau. Metrics arrive wrapped in `AGG()` so calculation is pushed down to Snowflake and honours the semantic definitions.

## Validate your numbers

After connecting, compare KPI values against a direct SQL query on the semantic view before publishing the dashboard.
