-- =====================================================================
-- Niger Delta Oil Spill and Environmental Risk Analysis
-- 01_data_cleaning.sql: data updates and standardization in PostgreSQL
-- =====================================================================
-- Database: niger_delta_oil_spill | Schema: oil_spill | Engine: PostgreSQL
--
-- Purpose
--   Text standardization, date repair and duplicate flagging were carried out in Power Query
--   before the cleaned data was imported into oil_spill.clean_incidents; the duplicate, empty-
--   record and no-spill flags arrive with the imported table. This file holds the updates applied
--   afterwards in PostgreSQL: LGA names that were first mapped with a 'proposed' basis and then
--   verified against published lists of Nigerian local government areas are promoted, and every
--   change is recorded in an audit table.
--
-- Notes
--   * Every change is logged in oil_spill.lga_basis_change_log. The raw LGA text (column lga)
--     is never modified.
--   * Prerequisite: the analysis view must exist (first statement of 02_views_and_filtering.sql),
--     because the audit table is limited to the names found in that view.
--   * Run the statements once, in order. Check the audit table first with the queries in
--     04_validation_and_audits.sql, and re-run the mapping check there afterwards.
-- =====================================================================

-- ---------------------------------------------------------------------
-- Create the audit table for the LGA basis changes
-- Lists every record whose LGA basis will change from 'proposed' to 'analyst_confirmed'.
-- The 29 names involved were found in published lists of Nigerian LGAs (Legit.ng, 2022;
-- Central Bank of Nigeria state and local government codes, 2014), in the state that most of
-- their records give. Palkoro is handled separately below. This statement changes no source data.
-- ---------------------------------------------------------------------
CREATE TABLE oil_spill.lga_basis_change_log AS
SELECT id,
       lga                    AS lga_raw,
       lga_standard           AS standard_before,
       lga_standard           AS standard_after,
       state_first_listed,
       lga_basis              AS basis_before,
       'analyst_confirmed'::text AS basis_after,
       'Name found in published LGA lists (Legit.ng 2022; CBN state and LG codes 2014)'::text AS evidence,
       now()                  AS logged_at
FROM oil_spill.clean_incidents
WHERE lga_basis = 'proposed'
  AND lga_standard <> 'Palkoro'
  AND lga_standard IN (SELECT DISTINCT lga_standard
                       FROM oil_spill.incidents_for_analysis
                       WHERE lga_basis = 'proposed');

-- ---------------------------------------------------------------------
-- Promote the verified LGA names
-- Sets the basis of the logged records to 'analyst_confirmed'. Only records that are still
-- 'proposed' and appear in the audit table with that outcome are updated.
-- ---------------------------------------------------------------------
UPDATE oil_spill.clean_incidents c
SET    lga_basis = l.basis_after
FROM   oil_spill.lga_basis_change_log l
WHERE  c.id = l.id
  AND  c.lga_basis = 'proposed'
  AND  l.basis_after = 'analyst_confirmed';

-- ---------------------------------------------------------------------
-- Log the Paikoro correction
-- Palkoro is a typing variant of Paikoro (Niger State). The correction was confirmed manually, and
-- Paikoro is in the published list. The affected records are added to the audit table first.
-- ---------------------------------------------------------------------
INSERT INTO oil_spill.lga_basis_change_log
       (id, lga_raw, standard_before, standard_after, state_first_listed,
        basis_before, basis_after, evidence, logged_at)
SELECT id, lga, lga_standard, 'Paikoro', state_first_listed, lga_basis, 'variant',
       'Analyst confirmed spelling variant of Paikoro (Niger); Paikoro is in the Legit.ng list 2022',
       now()
FROM oil_spill.clean_incidents
WHERE lga_standard = 'Palkoro' AND lga_basis = 'proposed';

-- ---------------------------------------------------------------------
-- Apply the Paikoro correction
-- Standardizes the name to Paikoro and sets the basis to 'variant' (a spelling variant of a
-- verified name) for the records logged above.
-- ---------------------------------------------------------------------
UPDATE oil_spill.clean_incidents c
SET    lga_standard = l.standard_after,
       lga_basis    = l.basis_after
FROM   oil_spill.lga_basis_change_log l
WHERE  c.id = l.id
  AND  l.standard_before = 'Palkoro'
  AND  c.lga_standard = 'Palkoro';
