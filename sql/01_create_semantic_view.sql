-- Create a semantic view over a care-gap style star schema (sample names).
-- Adjust database, schema and table names for your account.

CREATE OR REPLACE SEMANTIC VIEW my_db.my_schema.sv_care_gaps
  TABLES (
    care_gap AS my_db.my_schema.fact_care_gap
      PRIMARY KEY (care_gap_sk)
      COMMENT = 'One row per member care gap',
    member AS my_db.my_schema.dim_member
      PRIMARY KEY (member_sk),
    measure AS my_db.my_schema.dim_measure
      PRIMARY KEY (measure_sk)
  )
  RELATIONSHIPS (
    care_gap_to_member AS
      care_gap (member_sk) REFERENCES member,
    care_gap_to_measure AS
      care_gap (measure_sk) REFERENCES measure
  )
  DIMENSIONS (
    care_gap.gap_status_cd AS gap_status_cd
      COMMENT = 'Open / Closed_Compliant / Closed_Excluded',
    member.risk_tier_cd AS risk_tier_cd,
    measure.measure_cd AS measure_cd,
    measure.measure_name AS measure_name
  )
  METRICS (
    care_gap.open_gap_count AS
      SUM(CASE WHEN gap_status_cd = 'Open' THEN 1 ELSE 0 END)
      COMMENT = 'Count of currently open care gaps',
    care_gap.gap_closure_rate AS
      SUM(CASE WHEN numerator_ind = 'Y' THEN 1 ELSE 0 END)
      / NULLIF(SUM(CASE WHEN denominator_ind = 'Y' THEN 1 ELSE 0 END), 0)
      COMMENT = 'Numerator / denominator closure rate',
    care_gap.avg_days_to_gap_closure AS
      AVG(days_to_closure_cnt)
      COMMENT = 'Average days taken to close a gap'
  )
  COMMENT = 'Governed care-gap KPIs for BI and Cortex Analyst';
