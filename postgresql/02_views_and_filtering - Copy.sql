-- =====================================================================
-- Niger Delta Oil Spill and Environmental Risk Analysis
-- 02_views_and_filtering.sql: analysis view and exclusion waterfall
-- =====================================================================
-- Database: niger_delta_oil_spill | Schema: oil_spill | Engine: PostgreSQL
--
-- Purpose
--   Defines the analysis-ready view used by all later queries, and shows how many records each
--   exclusion rule removes.
--
-- Notes
--   * The view reads from oil_spill.clean_incidents and does not change it.
--   * Run the view definition first. It is safe to re-run (CREATE OR REPLACE).
-- =====================================================================

-- ---------------------------------------------------------------------
-- Analysis view of incidents
-- Keeps records with status 'confirmed' or 'reviewed' and removes records flagged as no-spill,
-- empty or duplicate copies. Records with status 'invalid' or 'inconclusive' drop out through
-- the status filter. The column is_confirmed is true for confirmed records, so results can be
-- shown for confirmed records only or for confirmed and reviewed records together. The
-- IS NOT TRUE tests ensure that a NULL flag never removes a record silently.
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW oil_spill.incidents_for_analysis AS
SELECT c.*,
       (c.status = 'confirmed') AS is_confirmed
FROM oil_spill.clean_incidents c
WHERE c.status IN ('confirmed', 'reviewed')
  AND c.is_no_spill      IS NOT TRUE
  AND c.is_empty_record  IS NOT TRUE
  AND c.is_dup_copy      IS NOT TRUE;

-- ---------------------------------------------------------------------
-- Exclusion waterfall
-- Counts how many records each exclusion rule removes. Each record is counted once, at the
-- first reason for exclusion, in this order: empty record, duplicate copy, invalid,
-- inconclusive, no-spill. The order changes how exclusions are split between steps, not the
-- number of records kept. records_remaining is the running total after each step.
-- ---------------------------------------------------------------------
WITH classified AS (
  SELECT id,
    CASE
      WHEN is_empty_record IS TRUE      THEN '1 empty record'
      WHEN is_dup_copy IS TRUE          THEN '2 duplicate copy'
      WHEN status = 'invalid'           THEN '3 invalid'
      WHEN status = 'inconclusive'      THEN '4 inconclusive'
      WHEN is_no_spill IS TRUE          THEN '5 no-spill'
      WHEN status IN ('confirmed','reviewed') THEN '6 kept'
      ELSE '9 unclassified'
    END AS step
  FROM oil_spill.clean_incidents
),
counts AS (
  SELECT step, COUNT(*) AS n FROM classified GROUP BY step
)
SELECT step, n AS records,
       SUM(n) OVER () AS total_records,
       SUM(n) OVER () - SUM(CASE WHEN step < '6' THEN n ELSE 0 END)
                        OVER (ORDER BY step) AS records_remaining
FROM counts
ORDER BY step;
