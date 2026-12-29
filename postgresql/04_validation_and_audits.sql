-- =====================================================================
-- Niger Delta Oil Spill and Environmental Risk Analysis
-- 04_validation_and_audits.sql: data quality checks and audit queries
-- =====================================================================
-- Database: niger_delta_oil_spill | Schema: oil_spill | Engine: PostgreSQL
--
-- Purpose
--   Read-only checks on the schema, the analysis view, the LGA mapping and its audit table, and
--   the completeness of location data.
--
-- Notes
--   * All queries are SELECT statements. Highlight a query and run it on its own.
--   * Queries marked 'before' are meant to be run before 01_data_cleaning.sql, those marked 'after'
--     afterwards.
--   * Expected values quoted in the comments refer to the data loaded in this project.
-- =====================================================================

-- ---------------------------------------------------------------------
-- Column names used in the analysis
-- Confirms that the columns used by the analysis queries exist in oil_spill.clean_incidents
-- and shows their data types.
-- ---------------------------------------------------------------------
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'oil_spill'
  AND table_name   = 'clean_incidents'
  AND (column_name ILIKE '%company%' OR column_name ILIKE '%lga%'
       OR column_name ILIKE '%habitat%' OR column_name ILIKE '%state%'
       OR column_name ILIKE '%cause%'   OR column_name ILIKE 'estimatedquantity%')
ORDER BY column_name;

-- ---------------------------------------------------------------------
-- Row counts of the analysis view
-- Total records in the view, confirmed and reviewed records, and records with no incident date.
-- Expected: 18,437 records (17,127 confirmed and 1,310 reviewed), of which 602 have no incident date.
-- ---------------------------------------------------------------------
SELECT COUNT(*)                                            AS view_rows,
       COUNT(*) FILTER (WHERE is_confirmed)                AS confirmed,
       COUNT(*) FILTER (WHERE NOT is_confirmed)            AS reviewed,
       COUNT(*) FILTER (WHERE incidentdate IS NULL)        AS undated_kept,
       COUNT(*) FILTER (WHERE incidentdate IS NULL AND is_confirmed)     AS undated_confirmed,
       COUNT(*) FILTER (WHERE incidentdate IS NULL AND NOT is_confirmed) AS undated_reviewed
FROM oil_spill.incidents_for_analysis;

-- ---------------------------------------------------------------------
-- LGA status and basis in the analysis view (before and after the LGA updates)
-- Records by LGA status and basis. After the updates in 01_data_cleaning.sql, expect
-- analyst_confirmed 1,124, variant 539 and proposed 0, with official 11,195 and alias_source 85
-- unchanged and a total of 18,437.
-- ---------------------------------------------------------------------
SELECT lga_status, lga_basis,
       COUNT(*)                                           AS records,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_records
FROM oil_spill.incidents_for_analysis
GROUP BY lga_status, lga_basis
ORDER BY records DESC;

-- ---------------------------------------------------------------------
-- Proposed LGA names in the analysis view (before)
-- Lists every LGA name with the basis 'proposed', with record counts, first and last year, the
-- states recorded and the raw spellings. Used to compare the names with published lists of
-- Nigerian LGAs and to see where the recorded state differs from the state of the LGA.
-- ---------------------------------------------------------------------
WITH p AS (
  SELECT lga_standard, COALESCE(lga, '(blank)') AS raw_lga,
         COALESCE(state_first_listed, 'blank') AS st, EXTRACT(YEAR FROM incidentdate)::int AS yr
  FROM oil_spill.incidents_for_analysis WHERE lga_basis = 'proposed'
),
a AS ( SELECT lga_standard, COUNT(*) AS records, MIN(yr) AS first_year, MAX(yr) AS last_year FROM p GROUP BY lga_standard ),
s AS ( SELECT lga_standard, string_agg(st || ':' || n, ', ' ORDER BY n DESC, st) AS states
       FROM (SELECT lga_standard, st, COUNT(*) AS n FROM p GROUP BY lga_standard, st) x GROUP BY lga_standard ),
r AS ( SELECT lga_standard, string_agg(raw_lga || ' (' || n || ')', ' | ' ORDER BY n DESC, raw_lga) AS raw_spellings
       FROM (SELECT lga_standard, raw_lga, COUNT(*) AS n FROM p GROUP BY lga_standard, raw_lga) y GROUP BY lga_standard )
SELECT a.lga_standard, a.records, a.first_year, a.last_year, s.states, r.raw_spellings
FROM a JOIN s USING (lga_standard) JOIN r USING (lga_standard)
ORDER BY a.records DESC, a.lga_standard;

-- ---------------------------------------------------------------------
-- Audit table check (after creating the audit table, before the updates)
-- Expects 29 distinct names and 1,118 logged records that are in the analysis view. If either
-- differs, do not run the updates.
-- ---------------------------------------------------------------------
SELECT COUNT(DISTINCT l.standard_before) AS names,
       COUNT(*) FILTER (WHERE v.id IS NOT NULL) AS records_in_view
FROM oil_spill.lga_basis_change_log l
LEFT JOIN oil_spill.incidents_for_analysis v ON v.id = l.id;

-- ---------------------------------------------------------------------
-- Records with no state, by habitat group, 2007 to 2024
-- Share of records with no first listed state in each habitat group, to see whether missing states
-- are linked to a habitat.
-- ---------------------------------------------------------------------
WITH base AS (
  SELECT CASE WHEN habitat_label IS NULL                       THEN 'no_label'
              WHEN habitat_label = 'Land'                      THEN 'land'
              WHEN habitat_label = 'Swamp'                     THEN 'swamp'
              WHEN habitat_label = 'Seasonal swamp'            THEN 'seasonal_swamp'
              WHEN habitat_label = 'Inland waters'             THEN 'inland_waters'
              WHEN habitat_label = 'Offshore'                  THEN 'offshore'
              WHEN habitat_label IN ('Near shore','Coastland') THEN 'near_shore_or_coastland'
              ELSE 'two_or_more' END                           AS habitat_group,
         state_first_listed
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2024-12-31'
)
SELECT habitat_group,
       COUNT(*)                                                  AS records,
       COUNT(*) FILTER (WHERE state_first_listed IS NULL)        AS no_state,
       ROUND(100.0 * COUNT(*) FILTER (WHERE state_first_listed IS NULL) / COUNT(*), 1) AS pct_no_state
FROM base GROUP BY habitat_group ORDER BY records DESC;

-- ---------------------------------------------------------------------
-- Concentration of records on single dates
-- The ten busiest incident dates for Rivers (RI) in 2023 and Bayelsa (BY) in 2024 from 1 January
-- to 30 October, with the state total and the number of days that have a record. Used to test
-- whether a peak is a batch of records on one date.
-- ---------------------------------------------------------------------
WITH d AS (
  SELECT state_first_listed AS state,
         incidentdate,
         COUNT(*)           AS records
  FROM oil_spill.incidents_for_analysis
  WHERE (state_first_listed = 'RI' AND incidentdate BETWEEN DATE '2023-01-01' AND DATE '2023-10-30')
     OR (state_first_listed = 'BY' AND incidentdate BETWEEN DATE '2024-01-01' AND DATE '2024-10-30')
  GROUP BY 1, 2
),
r AS (
  SELECT *,
         ROW_NUMBER() OVER (PARTITION BY state ORDER BY records DESC, incidentdate) AS rank_in_state,
         SUM(records)  OVER (PARTITION BY state)                                    AS state_total,
         COUNT(*)      OVER (PARTITION BY state)                                    AS days_with_records
  FROM d
)
SELECT state, rank_in_state, incidentdate, records, state_total, days_with_records
FROM r
WHERE rank_in_state <= 10
ORDER BY state, rank_in_state;
