-- Query metrics from a semantic view.
-- Metrics are aggregated by Snowflake using the governed definitions.

-- Overall KPIs
SELECT *
FROM SEMANTIC_VIEW(
  my_db.my_schema.sv_care_gaps
  METRICS care_gap.open_gap_count,
          care_gap.gap_closure_rate,
          care_gap.avg_days_to_gap_closure
);

-- Closure rate by measure
SELECT *
FROM SEMANTIC_VIEW(
  my_db.my_schema.sv_care_gaps
  METRICS care_gap.gap_closure_rate
  DIMENSIONS measure.measure_cd
)
ORDER BY gap_closure_rate DESC;

-- Open gaps by risk tier
SELECT *
FROM SEMANTIC_VIEW(
  my_db.my_schema.sv_care_gaps
  METRICS care_gap.open_gap_count
  DIMENSIONS member.risk_tier_cd
);
