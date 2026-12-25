-- Inspect an existing semantic view: list its metrics and dimensions.

DESCRIBE SEMANTIC VIEW my_db.my_schema.sv_care_gaps;

-- Only metrics
DESCRIBE SEMANTIC VIEW my_db.my_schema.sv_care_gaps;
SELECT "object_name", "parent_entity"
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
WHERE "object_kind" = 'METRIC';

-- Only dimensions
DESCRIBE SEMANTIC VIEW my_db.my_schema.sv_care_gaps;
SELECT DISTINCT "object_name", "parent_entity"
FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
WHERE "object_kind" = 'DIMENSION';
