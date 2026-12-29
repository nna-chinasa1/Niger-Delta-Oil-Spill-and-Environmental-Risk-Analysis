-- =====================================================================
-- Niger Delta Oil Spill and Environmental Risk Analysis
-- 03_exploratory_analysis.sql: summaries and aggregations
-- =====================================================================
-- Database: niger_delta_oil_spill | Schema: oil_spill | Engine: PostgreSQL
--
-- Purpose
--   Read-only queries on oil_spill.incidents_for_analysis that describe incidents over time, by
--   company, location, cause, habitat and quantity.
--
-- Notes
--   * All queries are SELECT statements and can be run one at a time (highlight a query, then run).
--   * Company names are the recorded names. They are not merged in the data; a successor company is
--     shown in its own column or row.
--   * Quantities have no stated unit in the source. Statistics are shown with the number of records
--     behind them and are not compared across companies.
--   * Cause is the reporter's attribution and is not verified. Counts of records are not a measure
--     of environmental performance.
--   * Full years 2007 to 2024 are used for conclusions. 2026 runs to 30 October and is compared
--     with the same months of earlier years.
--   * Sections: incidents over time; companies; location; causes; habitat; quantities.
-- =====================================================================


-- =====================================================================
-- Incidents over time
-- =====================================================================

-- ---------------------------------------------------------------------
-- Incidents by year
-- Records per incident year, split into confirmed and reviewed records. Records with no incident
-- date appear in a final row with an empty year.
-- ---------------------------------------------------------------------
SELECT EXTRACT(YEAR FROM incidentdate)::int            AS incident_year,
       COUNT(*)                                        AS incidents,
       COUNT(*) FILTER (WHERE is_confirmed)            AS confirmed,
       COUNT(*) FILTER (WHERE NOT is_confirmed)        AS reviewed
FROM oil_spill.incidents_for_analysis
GROUP BY 1
ORDER BY 1 NULLS LAST;

-- ---------------------------------------------------------------------
-- Same-months comparison by year
-- Counts the records from 1 January to 30 October and after 30 October for each year, so that 2026
-- (which runs to 30 October) can be set against the same months of earlier years without
-- scaling any figure.
-- ---------------------------------------------------------------------
SELECT EXTRACT(YEAR FROM incidentdate)::int AS incident_year,
       COUNT(*)                             AS full_year,
       COUNT(*) FILTER (WHERE (EXTRACT(MONTH FROM incidentdate),
                               EXTRACT(DAY   FROM incidentdate)) <= (10, 30)) AS jan_to_30_oct,
       COUNT(*) FILTER (WHERE (EXTRACT(MONTH FROM incidentdate),
                               EXTRACT(DAY   FROM incidentdate)) >  (10, 30)) AS after_30_oct
FROM oil_spill.incidents_for_analysis
WHERE incidentdate IS NOT NULL
  AND EXTRACT(YEAR FROM incidentdate) BETWEEN 2005 AND 2026
GROUP BY 1
ORDER BY 1;

-- ---------------------------------------------------------------------
-- Reporting lag by incident year
-- For each incident year: records with no report date, with a report date before the incident
-- date, and with a lag of 0 to 30, 31 to 90 and over 90 days between incident and report, with
-- the median lag in days. A total row is added with ROLLUP.
-- ---------------------------------------------------------------------
SELECT EXTRACT(YEAR FROM incidentdate)::int                           AS incident_year,
       COUNT(*)                                                       AS dated_incidents,
       COUNT(*) FILTER (WHERE reportdate IS NULL)                     AS no_report_date,
       COUNT(*) FILTER (WHERE reportdate < incidentdate)              AS report_before_incident,
       COUNT(*) FILTER (WHERE reportdate - incidentdate BETWEEN 0 AND 30)  AS within_30_days,
       COUNT(*) FILTER (WHERE reportdate - incidentdate BETWEEN 31 AND 90) AS days_31_to_90,
       COUNT(*) FILTER (WHERE reportdate - incidentdate > 90)         AS over_90_days,
       ROUND((percentile_cont(0.5) WITHIN GROUP (ORDER BY (reportdate - incidentdate))
              FILTER (WHERE reportdate >= incidentdate))::numeric, 0) AS median_lag_days
FROM oil_spill.incidents_for_analysis
WHERE incidentdate IS NOT NULL
GROUP BY ROLLUP (EXTRACT(YEAR FROM incidentdate)::int)
ORDER BY 1 NULLS LAST;


-- =====================================================================
-- Companies
-- =====================================================================

-- ---------------------------------------------------------------------
-- Company profile, 2007 to 2024
-- The 15 largest recorded company names in the full years 2007 to 2024: records, share of all
-- records, sabotage/theft records and their share, records with an estimated quantity, and the
-- median and 90th percentile of the quantities. Records with no company are kept as
-- '(no company)'.
-- ---------------------------------------------------------------------
WITH v AS (
  SELECT COALESCE(company_clean, '(no company)') AS company,
         cause_label,
         estimatedquantity_num
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2024-12-31'
)
SELECT company,
       COUNT(*)                                                         AS records,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)               AS pct_of_records,
       COUNT(*) FILTER (WHERE cause_label ILIKE 'sabotage%')            AS sabotage_theft,
       ROUND(100.0 * COUNT(*) FILTER (WHERE cause_label ILIKE 'sabotage%') / COUNT(*), 1) AS pct_sabotage,
       COUNT(estimatedquantity_num)                                     AS with_number,
       ROUND((percentile_cont(0.5) WITHIN GROUP (ORDER BY estimatedquantity_num))::numeric, 2) AS median_qty,
       ROUND((percentile_cont(0.9) WITHIN GROUP (ORDER BY estimatedquantity_num))::numeric, 2) AS p90_qty
FROM v
GROUP BY company
ORDER BY records DESC
LIMIT 15;

-- ---------------------------------------------------------------------
-- Reporting coverage by company
-- Years covered by the records of the 20 largest names (dated records, 2005 to 2026): first and
-- last year, years with records, years without records inside the span, and years with fewer
-- than 5 records.
-- ---------------------------------------------------------------------
WITH v AS (
  SELECT COALESCE(company_clean, '(no company)') AS company,
         EXTRACT(YEAR FROM incidentdate)::int    AS yr
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate IS NOT NULL
    AND EXTRACT(YEAR FROM incidentdate) BETWEEN 2005 AND 2026
),
per AS (
  SELECT company, yr, COUNT(*) AS n FROM v GROUP BY company, yr
),
spans AS (
  SELECT company,
         SUM(n)                           AS records,
         MIN(yr)                          AS first_year,
         MAX(yr)                          AS last_year,
         COUNT(*)                         AS years_with_records,
         COUNT(*) FILTER (WHERE n < 5)    AS years_under_5_records
  FROM per GROUP BY company
)
SELECT company, records, first_year, last_year,
       (last_year - first_year + 1)                      AS span_years,
       years_with_records,
       (last_year - first_year + 1 - years_with_records) AS no_record_years_in_span,
       years_under_5_records,
       SUM(records) OVER ()                              AS all_companies_records
FROM spans
ORDER BY records DESC
LIMIT 20;

-- ---------------------------------------------------------------------
-- Records by company and year
-- Dated records per year, 2005 to 2026, for 11 named companies, with one column for all other
-- names and records with no company. Names are not merged: for example NAOC and OANDO, and
-- SPDC and RENAISSANCE, are in separate columns.
-- ---------------------------------------------------------------------
SELECT EXTRACT(YEAR FROM incidentdate)::int                                AS incident_year,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'NAOC')               AS naoc,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'OANDO')              AS oando,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'SPDC')               AS spdc,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'RENAISSANCE')        AS renaissance,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'MPN')                AS mpn,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'PPMC')               AS ppmc,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'CHEVRON')            AS chevron,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'NPDC')               AS npdc,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'HERITAGE')           AS heritage,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'SEPLAT')             AS seplat,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'TOTAL')              AS total_co,
       COUNT(*) FILTER (WHERE company_clean IS NULL
                           OR UPPER(company_clean) NOT IN
                              ('NAOC','OANDO','SPDC','RENAISSANCE','MPN','PPMC',
                               'CHEVRON','NPDC','HERITAGE','SEPLAT','TOTAL'))   AS all_other_and_no_company,
       COUNT(*)                                                            AS all_records
FROM oil_spill.incidents_for_analysis
WHERE incidentdate IS NOT NULL
  AND EXTRACT(YEAR FROM incidentdate) BETWEEN 2005 AND 2026
GROUP BY 1
ORDER BY 1;

-- ---------------------------------------------------------------------
-- Records by company, 2022 to 2026 (same months)
-- Records from 1 January to 30 October of 2022 to 2026 for the 12 largest companies, with one row
-- for all the others.
-- ---------------------------------------------------------------------
WITH base AS (
  SELECT COALESCE(company_clean, '(no company)') AS company,
         EXTRACT(YEAR FROM incidentdate)::int    AS yr
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate IS NOT NULL
    AND (EXTRACT(MONTH FROM incidentdate),
         EXTRACT(DAY   FROM incidentdate)) <= (10, 30)
    AND EXTRACT(YEAR FROM incidentdate) BETWEEN 2022 AND 2026
),
tot AS (
  SELECT company,
         COUNT(*) FILTER (WHERE yr = 2022) AS y2022,
         COUNT(*) FILTER (WHERE yr = 2023) AS y2023,
         COUNT(*) FILTER (WHERE yr = 2024) AS y2024,
         COUNT(*) FILTER (WHERE yr = 2025) AS y2025,
         COUNT(*) FILTER (WHERE yr = 2026) AS y2026,
         COUNT(*)                          AS total_5_years
  FROM base GROUP BY company
),
ranked AS (
  SELECT *, ROW_NUMBER() OVER (ORDER BY total_5_years DESC) AS rn FROM tot
)
SELECT * FROM (
  SELECT company, y2022, y2023, y2024, y2025, y2026, total_5_years
  FROM ranked WHERE rn <= 12
  UNION ALL
  SELECT 'All other companies',
         COALESCE(SUM(y2022), 0)::bigint, COALESCE(SUM(y2023), 0)::bigint,
         COALESCE(SUM(y2024), 0)::bigint, COALESCE(SUM(y2025), 0)::bigint,
         COALESCE(SUM(y2026), 0)::bigint, COALESCE(SUM(total_5_years), 0)::bigint
  FROM ranked WHERE rn > 12
) x
ORDER BY (company = 'All other companies'), total_5_years DESC;

-- ---------------------------------------------------------------------
-- Monthly records for four company names
-- Monthly records from January 2024 to 30 October 2026 for four recorded names, to see when a
-- name starts or stops appearing in the data.
-- ---------------------------------------------------------------------
SELECT to_char(date_trunc('month', incidentdate), 'YYYY-MM')        AS month,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'NAOC')        AS naoc,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'OANDO')       AS oando,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'SPDC')        AS spdc,
       COUNT(*) FILTER (WHERE UPPER(company_clean) = 'RENAISSANCE') AS renaissance,
       COUNT(*)                                                     AS all_companies
FROM oil_spill.incidents_for_analysis
WHERE incidentdate >= DATE '2024-01-01'
  AND incidentdate <= DATE '2026-10-30'
GROUP BY 1
ORDER BY 1;


-- =====================================================================
-- Location
-- =====================================================================

-- ---------------------------------------------------------------------
-- Records by state, 2022 to 2026 (same months)
-- Records from 1 January to 30 October of 2022 to 2026 by first listed state. Records with no
-- state are shown as '(blank)'.
-- ---------------------------------------------------------------------
WITH base AS (
  SELECT state_first_listed,
         EXTRACT(YEAR FROM incidentdate)::int AS yr
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate IS NOT NULL
    AND (EXTRACT(MONTH FROM incidentdate),
         EXTRACT(DAY   FROM incidentdate)) <= (10, 30)
    AND EXTRACT(YEAR FROM incidentdate) BETWEEN 2022 AND 2026
)
SELECT COALESCE(state_first_listed, '(blank)')   AS state,
       COUNT(*) FILTER (WHERE yr = 2022)         AS y2022,
       COUNT(*) FILTER (WHERE yr = 2023)         AS y2023,
       COUNT(*) FILTER (WHERE yr = 2024)         AS y2024,
       COUNT(*) FILTER (WHERE yr = 2025)         AS y2025,
       COUNT(*) FILTER (WHERE yr = 2026)         AS y2026,
       COUNT(*)                                  AS total_5_years
FROM base
GROUP BY 1
ORDER BY total_5_years DESC;

-- ---------------------------------------------------------------------
-- Company group by state, 2022 to 2026 (same months)
-- Records by state (RI, BY, DE and all other states) and by company group: NAOC with OANDO,
-- SPDC with RENAISSANCE, and all other companies. The groups are used in this query only; names
-- are not merged in the data.
-- ---------------------------------------------------------------------
WITH base AS (
  SELECT CASE WHEN state_first_listed IN ('RI','BY','DE')
              THEN state_first_listed ELSE 'Other or blank' END AS state_group,
         CASE WHEN UPPER(company_clean) IN ('NAOC','OANDO')       THEN 'NAOC + OANDO'
              WHEN UPPER(company_clean) IN ('SPDC','RENAISSANCE') THEN 'SPDC + RENAISSANCE'
              ELSE 'All other companies' END                       AS company_group,
         EXTRACT(YEAR FROM incidentdate)::int                      AS yr
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate IS NOT NULL
    AND (EXTRACT(MONTH FROM incidentdate),
         EXTRACT(DAY   FROM incidentdate)) <= (10, 30)
    AND EXTRACT(YEAR FROM incidentdate) BETWEEN 2022 AND 2026
)
SELECT state_group, company_group,
       COUNT(*) FILTER (WHERE yr = 2022) AS y2022,
       COUNT(*) FILTER (WHERE yr = 2023) AS y2023,
       COUNT(*) FILTER (WHERE yr = 2024) AS y2024,
       COUNT(*) FILTER (WHERE yr = 2025) AS y2025,
       COUNT(*) FILTER (WHERE yr = 2026) AS y2026,
       COUNT(*)                          AS total_5_years
FROM base
GROUP BY state_group, company_group
ORDER BY state_group, company_group;

-- ---------------------------------------------------------------------
-- State group by company, 2007 to 2024
-- Each record is counted under its first listed state: the six most frequent state codes, all
-- other states, and no state. The 12 largest companies are shown, with one row for the rest.
-- ---------------------------------------------------------------------
WITH base AS (
  SELECT COALESCE(company_clean, '(no company)') AS company,
         CASE WHEN state_first_listed IS NULL THEN 'blank'
              WHEN state_first_listed IN ('RI','BY','DE','AK','IM','ED') THEN state_first_listed
              ELSE 'other_state' END AS sg
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2024-12-31'
),
tot AS (
  SELECT company, COUNT(*) AS records,
         COUNT(*) FILTER (WHERE sg = 'RI') AS st_ri, COUNT(*) FILTER (WHERE sg = 'BY') AS st_by,
         COUNT(*) FILTER (WHERE sg = 'DE') AS st_de, COUNT(*) FILTER (WHERE sg = 'AK') AS st_ak,
         COUNT(*) FILTER (WHERE sg = 'IM') AS st_im, COUNT(*) FILTER (WHERE sg = 'ED') AS st_ed,
         COUNT(*) FILTER (WHERE sg = 'other_state') AS st_other, COUNT(*) FILTER (WHERE sg = 'blank') AS st_blank
  FROM base GROUP BY company
),
ranked AS ( SELECT *, ROW_NUMBER() OVER (ORDER BY records DESC) AS rn FROM tot )
SELECT * FROM (
  SELECT company, records, st_ri, st_by, st_de, st_ak, st_im, st_ed, st_other, st_blank FROM ranked WHERE rn <= 12
  UNION ALL
  SELECT 'All other companies and (no company)', SUM(records)::bigint, SUM(st_ri)::bigint, SUM(st_by)::bigint,
         SUM(st_de)::bigint, SUM(st_ak)::bigint, SUM(st_im)::bigint, SUM(st_ed)::bigint,
         SUM(st_other)::bigint, SUM(st_blank)::bigint FROM ranked WHERE rn > 12 ) x
ORDER BY (company LIKE 'All other%'), records DESC;

-- ---------------------------------------------------------------------
-- LGA coverage by company, 2007 to 2024
-- How much of each company's data has an LGA: mapped with a verified basis (official,
-- analyst_confirmed or variant), mapped with the alias_source basis, mapped with the proposed
-- basis, blank, and not in the lookup or unmapped. The 12 largest companies plus all others.
-- ---------------------------------------------------------------------
WITH win AS (
  SELECT COALESCE(company_clean, '(no company)') AS company, lga_status, lga_basis
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2024-12-31'
),
tot AS (
  SELECT company, COUNT(*) AS records,
         COUNT(*) FILTER (WHERE lga_status = 'Mapped'
                            AND lga_basis IN ('official','analyst_confirmed','variant')) AS mapped_verified,
         COUNT(*) FILTER (WHERE lga_status = 'Mapped' AND lga_basis = 'alias_source') AS mapped_alias_source,
         COUNT(*) FILTER (WHERE lga_status = 'Mapped' AND lga_basis = 'proposed')     AS mapped_proposed,
         COUNT(*) FILTER (WHERE lga_status = 'Blank')                                 AS lga_blank,
         COUNT(*) FILTER (WHERE lga_status IS DISTINCT FROM 'Mapped'
                            AND lga_status IS DISTINCT FROM 'Blank')                  AS not_in_lookup_or_unmapped
  FROM win GROUP BY company
),
ranked AS ( SELECT *, ROW_NUMBER() OVER (ORDER BY records DESC) AS rn FROM tot )
SELECT * FROM ( SELECT company, records, mapped_verified, mapped_alias_source, mapped_proposed,
                       lga_blank, not_in_lookup_or_unmapped FROM ranked WHERE rn <= 12
  UNION ALL
  SELECT 'All other companies and (no company)', SUM(records)::bigint, SUM(mapped_verified)::bigint,
         SUM(mapped_alias_source)::bigint, SUM(mapped_proposed)::bigint, SUM(lga_blank)::bigint,
         SUM(not_in_lookup_or_unmapped)::bigint FROM ranked WHERE rn > 12 ) x
ORDER BY (company LIKE 'All other%'), records DESC;

-- ---------------------------------------------------------------------
-- Most frequent LGAs by company, 2007 to 2024
-- The three most frequent LGAs of each of the 12 largest companies among mapped records, with
-- the share of the company's mapped records and how many of those records rest on a proposed
-- (unverified) name.
-- ---------------------------------------------------------------------
WITH win AS (
  SELECT COALESCE(company_clean, '(no company)') AS company, lga_standard, lga_basis, lga_status
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2024-12-31'
),
top12 AS ( SELECT company FROM win GROUP BY company ORDER BY COUNT(*) DESC LIMIT 12 ),
per AS ( SELECT company, lga_standard, COUNT(*) AS n,
                COUNT(*) FILTER (WHERE lga_basis = 'proposed') AS n_proposed
         FROM win WHERE lga_status = 'Mapped' GROUP BY company, lga_standard ),
r AS ( SELECT *, ROW_NUMBER() OVER (PARTITION BY company ORDER BY n DESC, lga_standard) AS rank_in_company,
              SUM(n) OVER (PARTITION BY company) AS company_mapped FROM per )
SELECT company, rank_in_company, lga_standard, n AS records,
       ROUND(100.0 * n / company_mapped, 1) AS pct_of_company_mapped, n_proposed, company_mapped
FROM r WHERE rank_in_company <= 3 AND company IN (SELECT company FROM top12)
ORDER BY company_mapped DESC, company, rank_in_company;


-- =====================================================================
-- Causes
-- =====================================================================

-- ---------------------------------------------------------------------
-- Recorded cause by period
-- Recorded cause by period of incident date. Records with no cause label are shown by their
-- status. Cause is the reporter's attribution and is not verified.
-- ---------------------------------------------------------------------
SELECT COALESCE(cause_label, '(no label: ' || COALESCE(cause_status, 'blank') || ')') AS cause,
       COUNT(*) FILTER (WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2013-12-31') AS y2007_2013,
       COUNT(*) FILTER (WHERE incidentdate BETWEEN DATE '2014-01-01' AND DATE '2021-12-31') AS y2014_2021,
       COUNT(*) FILTER (WHERE incidentdate BETWEEN DATE '2022-01-01' AND DATE '2024-12-31') AS y2022_2024,
       COUNT(*) FILTER (WHERE incidentdate >= DATE '2025-01-01')                           AS y2025_2026,
       COUNT(*) FILTER (WHERE incidentdate IS NULL OR incidentdate < DATE '2007-01-01')    AS other_or_undated,
       COUNT(*)                                                                            AS total
FROM oil_spill.incidents_for_analysis
GROUP BY 1
ORDER BY total DESC;

-- ---------------------------------------------------------------------
-- Cause group by company group, 2022 to 2026 (same months)
-- Sabotage/theft, other labelled causes and no label, by company group (NAOC with OANDO, SPDC
-- with RENAISSANCE, all other companies), from 1 January to 30 October of 2022 to 2026.
-- ---------------------------------------------------------------------
WITH base AS (
  SELECT CASE WHEN UPPER(company_clean) IN ('NAOC','OANDO')       THEN 'NAOC + OANDO'
              WHEN UPPER(company_clean) IN ('SPDC','RENAISSANCE') THEN 'SPDC + RENAISSANCE'
              ELSE 'All other companies' END                       AS company_group,
         CASE WHEN cause_label ILIKE 'sabotage%'                   THEN 'Sabotage/theft'
              WHEN cause_label IS NOT NULL                         THEN 'Other labelled cause'
              ELSE 'No label' END                                  AS cause_group,
         EXTRACT(YEAR FROM incidentdate)::int                      AS yr
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate IS NOT NULL
    AND (EXTRACT(MONTH FROM incidentdate),
         EXTRACT(DAY   FROM incidentdate)) <= (10, 30)
    AND EXTRACT(YEAR FROM incidentdate) BETWEEN 2022 AND 2026
)
SELECT company_group, cause_group,
       COUNT(*) FILTER (WHERE yr = 2022) AS y2022,
       COUNT(*) FILTER (WHERE yr = 2023) AS y2023,
       COUNT(*) FILTER (WHERE yr = 2024) AS y2024,
       COUNT(*) FILTER (WHERE yr = 2025) AS y2025,
       COUNT(*) FILTER (WHERE yr = 2026) AS y2026,
       COUNT(*)                          AS total_5_years
FROM base
GROUP BY company_group, cause_group
ORDER BY company_group, cause_group;

-- ---------------------------------------------------------------------
-- Recorded cause by company, 2007 to 2024
-- Recorded cause for the 12 largest companies, with one row for all others. Records with no
-- company are kept in the last row.
-- ---------------------------------------------------------------------
WITH base AS (
  SELECT COALESCE(company_clean, '(no company)') AS company,
         CASE WHEN cause_label IS NULL                    THEN 'no_label'
              WHEN cause_label ILIKE 'sabotage%'          THEN 'sabotage_theft'
              WHEN cause_label ILIKE 'equipment%'         THEN 'equipment_failure'
              WHEN cause_label ILIKE 'corrosion%'         THEN 'corrosion'
              WHEN cause_label ILIKE 'operational%'       THEN 'operational_error'
              WHEN cause_label ILIKE 'yet to determine%'  THEN 'yet_to_determine'
              ELSE 'other_label' END                      AS cg
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2024-12-31'
),
tot AS ( SELECT company, COUNT(*) AS records, COUNT(*) FILTER (WHERE cg = 'sabotage_theft') AS sabotage_theft,
         COUNT(*) FILTER (WHERE cg = 'equipment_failure') AS equipment_failure, COUNT(*) FILTER (WHERE cg = 'corrosion') AS corrosion,
         COUNT(*) FILTER (WHERE cg = 'operational_error') AS operational_error, COUNT(*) FILTER (WHERE cg = 'yet_to_determine') AS yet_to_determine,
         COUNT(*) FILTER (WHERE cg = 'other_label') AS other_label, COUNT(*) FILTER (WHERE cg = 'no_label') AS no_label
         FROM base GROUP BY company ),
ranked AS ( SELECT *, ROW_NUMBER() OVER (ORDER BY records DESC) AS rn FROM tot )
SELECT * FROM (
  SELECT company, records, sabotage_theft, equipment_failure, corrosion, operational_error,
         yet_to_determine, other_label, no_label FROM ranked WHERE rn <= 12
  UNION ALL
  SELECT 'All other companies and (no company)', SUM(records)::bigint, SUM(sabotage_theft)::bigint,
         SUM(equipment_failure)::bigint, SUM(corrosion)::bigint, SUM(operational_error)::bigint,
         SUM(yet_to_determine)::bigint, SUM(other_label)::bigint, SUM(no_label)::bigint
  FROM ranked WHERE rn > 12 ) x
ORDER BY (company LIKE 'All other%'), records DESC;


-- =====================================================================
-- Habitat
-- =====================================================================

-- ---------------------------------------------------------------------
-- Habitat labels
-- Records by habitat label. Records with no label are shown by their status.
-- ---------------------------------------------------------------------
SELECT COALESCE(habitat_label, '(no label: ' || COALESCE(habitat_status, 'blank') || ')') AS habitat,
       COUNT(*)                                                      AS records,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1)            AS pct_of_records
FROM oil_spill.incidents_for_analysis
GROUP BY 1
ORDER BY records DESC;

-- ---------------------------------------------------------------------
-- Habitat group by company, 2007 to 2024
-- The habitat labels are grouped into land, swamp, seasonal swamp, inland waters, offshore, near
-- shore or coastland, two or more habitats, and no label. The 12 largest companies plus all others.
-- ---------------------------------------------------------------------
WITH base AS (
  SELECT COALESCE(company_clean, '(no company)') AS company,
         CASE WHEN habitat_label IS NULL                       THEN 'no_label'
              WHEN habitat_label = 'Land'                      THEN 'land'
              WHEN habitat_label = 'Swamp'                     THEN 'swamp'
              WHEN habitat_label = 'Seasonal swamp'            THEN 'seasonal_swamp'
              WHEN habitat_label = 'Inland waters'             THEN 'inland_waters'
              WHEN habitat_label = 'Offshore'                  THEN 'offshore'
              WHEN habitat_label IN ('Near shore','Coastland') THEN 'near_shore_or_coastland'
              ELSE 'two_or_more' END                           AS hg
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2024-12-31'
),
tot AS ( SELECT company, COUNT(*) AS records, COUNT(*) FILTER (WHERE hg = 'land') AS land,
         COUNT(*) FILTER (WHERE hg = 'swamp') AS swamp, COUNT(*) FILTER (WHERE hg = 'seasonal_swamp') AS seasonal_swamp,
         COUNT(*) FILTER (WHERE hg = 'inland_waters') AS inland_waters, COUNT(*) FILTER (WHERE hg = 'offshore') AS offshore,
         COUNT(*) FILTER (WHERE hg = 'near_shore_or_coastland') AS near_shore_or_coastland,
         COUNT(*) FILTER (WHERE hg = 'two_or_more') AS two_or_more, COUNT(*) FILTER (WHERE hg = 'no_label') AS no_label
         FROM base GROUP BY company ),
ranked AS ( SELECT *, ROW_NUMBER() OVER (ORDER BY records DESC) AS rn FROM tot )
SELECT * FROM (
  SELECT company, records, land, swamp, seasonal_swamp, inland_waters, offshore,
         near_shore_or_coastland, two_or_more, no_label FROM ranked WHERE rn <= 12
  UNION ALL
  SELECT 'All other companies and (no company)', SUM(records)::bigint, SUM(land)::bigint, SUM(swamp)::bigint,
         SUM(seasonal_swamp)::bigint, SUM(inland_waters)::bigint, SUM(offshore)::bigint,
         SUM(near_shore_or_coastland)::bigint, SUM(two_or_more)::bigint, SUM(no_label)::bigint
  FROM ranked WHERE rn > 12 ) x
ORDER BY (company LIKE 'All other%'), records DESC;

-- ---------------------------------------------------------------------
-- Cause and quantity by habitat group, 2007 to 2024
-- For each habitat group: records, records with a cause label, sabotage/theft records and their
-- share among labelled records, records with a quantity, and the median and 90th percentile of
-- the quantities.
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
         cause_label, estimatedquantity_num
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2024-12-31'
)
SELECT habitat_group, COUNT(*) AS records, COUNT(cause_label) AS with_cause,
       COUNT(*) FILTER (WHERE cause_label ILIKE 'sabotage%') AS sabotage_theft,
       ROUND(100.0 * COUNT(*) FILTER (WHERE cause_label ILIKE 'sabotage%')
             / NULLIF(COUNT(cause_label), 0), 1) AS pct_sabotage_of_labelled,
       COUNT(estimatedquantity_num) AS with_number,
       ROUND((percentile_cont(0.5) WITHIN GROUP (ORDER BY estimatedquantity_num))::numeric, 2) AS median_qty,
       ROUND((percentile_cont(0.9) WITHIN GROUP (ORDER BY estimatedquantity_num))::numeric, 2) AS p90_qty
FROM base GROUP BY habitat_group ORDER BY records DESC;

-- ---------------------------------------------------------------------
-- Sabotage/theft share within land and swamp, by company
-- For the 12 largest companies: labelled records and the share of sabotage/theft within the
-- habitat 'Land' and within 'Swamp'. Tests whether differences between companies remain within
-- the same habitat.
-- ---------------------------------------------------------------------
WITH win AS (
  SELECT COALESCE(company_clean, '(no company)') AS company, habitat_label, cause_label
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2024-12-31'
),
top12 AS ( SELECT company FROM win GROUP BY company ORDER BY COUNT(*) DESC LIMIT 12 )
SELECT company,
       COUNT(*) FILTER (WHERE habitat_label = 'Land'  AND cause_label IS NOT NULL) AS land_with_cause,
       ROUND(100.0 * COUNT(*) FILTER (WHERE habitat_label = 'Land' AND cause_label ILIKE 'sabotage%')
             / NULLIF(COUNT(*) FILTER (WHERE habitat_label = 'Land' AND cause_label IS NOT NULL), 0), 1) AS land_pct_sabotage,
       COUNT(*) FILTER (WHERE habitat_label = 'Swamp' AND cause_label IS NOT NULL) AS swamp_with_cause,
       ROUND(100.0 * COUNT(*) FILTER (WHERE habitat_label = 'Swamp' AND cause_label ILIKE 'sabotage%')
             / NULLIF(COUNT(*) FILTER (WHERE habitat_label = 'Swamp' AND cause_label IS NOT NULL), 0), 1) AS swamp_pct_sabotage
FROM win WHERE company IN (SELECT company FROM top12)
GROUP BY company ORDER BY COUNT(*) DESC;


-- =====================================================================
-- Quantities
-- =====================================================================

-- ---------------------------------------------------------------------
-- Estimated quantity by status
-- Records by quantity status: records with a number, minimum, median, 90th and 99th percentiles
-- and maximum. Almost all numbers have no stated unit in the source, so nothing is converted
-- or added across units.
-- ---------------------------------------------------------------------
SELECT estimatedquantity_status                                              AS status,
       COUNT(*)                                                              AS records,
       COUNT(estimatedquantity_num)                                          AS with_number,
       MIN(estimatedquantity_num)                                            AS min_value,
       ROUND((percentile_cont(0.5)  WITHIN GROUP (ORDER BY estimatedquantity_num))::numeric, 2) AS median,
       ROUND((percentile_cont(0.9)  WITHIN GROUP (ORDER BY estimatedquantity_num))::numeric, 2) AS p90,
       ROUND((percentile_cont(0.99) WITHIN GROUP (ORDER BY estimatedquantity_num))::numeric, 2) AS p99,
       MAX(estimatedquantity_num)                                            AS max_value
FROM oil_spill.incidents_for_analysis
GROUP BY 1
ORDER BY records DESC;

-- ---------------------------------------------------------------------
-- Largest estimated quantities
-- The 15 largest estimated quantities, with record id, date, company, state, cause, unit and
-- status.
-- ---------------------------------------------------------------------
SELECT id, incidentdate, company_clean, state_first_listed, cause_label,
       estimatedquantity_num, estimatedquantity_unit, estimatedquantity_status
FROM oil_spill.incidents_for_analysis
WHERE estimatedquantity_num IS NOT NULL
ORDER BY estimatedquantity_num DESC
LIMIT 15;

-- ---------------------------------------------------------------------
-- Quantity coverage and size by year
-- For each incident year, 2005 to 2026: records, records with a number and their share, records
-- with the value 0, and the median, 90th percentile and maximum.
-- ---------------------------------------------------------------------
SELECT EXTRACT(YEAR FROM incidentdate)::int                                   AS incident_year,
       COUNT(*)                                                               AS records,
       COUNT(estimatedquantity_num)                                           AS with_number,
       ROUND(100.0 * COUNT(estimatedquantity_num) / COUNT(*), 1)              AS pct_with_number,
       COUNT(*) FILTER (WHERE estimatedquantity_num = 0)                      AS zero_values,
       ROUND((percentile_cont(0.5) WITHIN GROUP (ORDER BY estimatedquantity_num))::numeric, 2) AS median,
       ROUND((percentile_cont(0.9) WITHIN GROUP (ORDER BY estimatedquantity_num))::numeric, 2) AS p90,
       MAX(estimatedquantity_num)                                             AS max_value
FROM oil_spill.incidents_for_analysis
WHERE incidentdate IS NOT NULL
  AND EXTRACT(YEAR FROM incidentdate) BETWEEN 2005 AND 2026
GROUP BY 1
ORDER BY 1;

-- ---------------------------------------------------------------------
-- Quantity completeness and distribution by company, 2007 to 2024
-- For the 12 largest companies: records, records with a number and their share, records with
-- status not_recorded, zero values, numbers with a stated unit, median, 90th percentile and
-- maximum, and the number and median for records in the habitat 'Land'.
-- ---------------------------------------------------------------------
WITH win AS (
  SELECT COALESCE(company_clean, '(no company)') AS company,
         habitat_label, estimatedquantity_num, estimatedquantity_status, estimatedquantity_unit
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2024-12-31'
),
top12 AS ( SELECT company FROM win GROUP BY company ORDER BY COUNT(*) DESC LIMIT 12 )
SELECT company,
       COUNT(*)                                                       AS records,
       COUNT(estimatedquantity_num)                                   AS with_number,
       ROUND(100.0 * COUNT(estimatedquantity_num) / COUNT(*), 1)      AS pct_with_number,
       COUNT(*) FILTER (WHERE estimatedquantity_status = 'not_recorded') AS not_recorded,
       COUNT(*) FILTER (WHERE estimatedquantity_num = 0)              AS zero_values,
       COUNT(*) FILTER (WHERE estimatedquantity_num IS NOT NULL
                          AND estimatedquantity_unit IS DISTINCT FROM 'not stated in the source') AS with_stated_unit,
       ROUND((percentile_cont(0.5) WITHIN GROUP (ORDER BY estimatedquantity_num))::numeric, 2) AS median_qty,
       ROUND((percentile_cont(0.9) WITHIN GROUP (ORDER BY estimatedquantity_num))::numeric, 2) AS p90_qty,
       MAX(estimatedquantity_num)                                     AS max_qty,
       COUNT(estimatedquantity_num) FILTER (WHERE habitat_label = 'Land') AS land_with_number,
       ROUND((percentile_cont(0.5) WITHIN GROUP (ORDER BY estimatedquantity_num)
              FILTER (WHERE habitat_label = 'Land'))::numeric, 2)     AS land_median_qty
FROM win
WHERE company IN (SELECT company FROM top12)
GROUP BY company
ORDER BY COUNT(*) DESC;

-- ---------------------------------------------------------------------
-- Totals of plain numbers by company, 2007 to 2024
-- Totals of the plain numbers (unit not stated) for the 12 largest companies, shown with and
-- without the five largest values. A total is meaningful only if all plain numbers share one
-- unit, which is not verified, and it depends heavily on a few records, so totals are not used to
-- rank companies.
-- ---------------------------------------------------------------------
WITH win AS (
  SELECT COALESCE(company_clean, '(no company)') AS company,
         estimatedquantity_num AS q, estimatedquantity_status AS st
  FROM oil_spill.incidents_for_analysis
  WHERE incidentdate BETWEEN DATE '2007-01-01' AND DATE '2024-12-31'
),
top12 AS ( SELECT company FROM win GROUP BY company ORDER BY COUNT(*) DESC LIMIT 12 ),
ranked AS (
  SELECT company, q, ROW_NUMBER() OVER (PARTITION BY company ORDER BY q DESC) AS rn
  FROM win WHERE st = 'reported_number' AND q IS NOT NULL
)
SELECT company,
       COUNT(*)                                                         AS plain_numbers,
       ROUND(SUM(q), 1)                                                 AS total_if_same_unit,
       ROUND(SUM(q) FILTER (WHERE rn <= 5), 1)                          AS five_largest,
       ROUND(SUM(q) FILTER (WHERE rn > 5), 1)                           AS total_without_five_largest,
       ROUND(100.0 * SUM(q) FILTER (WHERE rn <= 5) / NULLIF(SUM(q), 0), 1) AS pct_in_five_largest
FROM ranked
WHERE company IN (SELECT company FROM top12)
GROUP BY company
ORDER BY SUM(q) DESC;
