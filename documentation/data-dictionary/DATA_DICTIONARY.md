# Niger Delta Oil Spill and Environmental Risk Analysis
# Master Data Dictionary and Data Lineage Reference

**Scope:** Consolidated reference for NOSDRA source data, Excel/Power Query, PostgreSQL and Power BI.  
**Source extract:** 21,085 records × 42 fields.  
**Excel Power Query output:** 21,085 rows × 80 columns.  
**PostgreSQL analytical view:** 18,437 rows × 81 columns.

> This is an independent portfolio analysis of reported incident records. It is not an official NOSDRA publication or endorsement. Source-reported information, analyst-derived classifications and analytical calculations are distinguished throughout.

## 1. Purpose and workflow

This document is the single consolidated dictionary for the project. It describes source fields, transformed fields, database objects, data-quality classifications, analytical filters and reporting-layer fields.

Workflow:
1. NOSDRA Nigerian Oil Spill Monitor source extract (`raw_nosdra`).
2. Excel / Power Query parsing, cleaning, standardisation and validation.
3. PostgreSQL storage, analytical filtering, audit records and exploratory SQL.
4. Power BI transformations, semantic model, measures, calculated tables and report pages.

The dataset contains reported incident records. It must not be interpreted as a complete census of all spills, independent proof of environmental contamination, laboratory evidence, verified causation or proof of legal responsibility.

## 2. Source and dataset inventory

**Source organisation:** National Oil Spill Detection and Response Agency (NOSDRA).  
**Source platform:** Nigerian Oil Spill Monitor.  
**Extract:** 21,085 records and 42 source columns.

| Stage | Object | Rows | Columns | Description |
|---|---|---:|---:|---|
| Source | NOSDRA extract / `raw_nosdra` | 21,085 | 42 | Preserved source snapshot |
| Excel / Power Query | `clean_incidents` output | 21,085 | 80 | Cleaned and enriched output |
| PostgreSQL | `oil_spill.clean_incidents` | 21,085 | 80 | Structured cleaned table |
| PostgreSQL | `oil_spill.lga_basis_change_log` | Audit rows | Audit schema | LGA mapping-basis audit |
| PostgreSQL | `oil_spill.incidents_for_analysis` | 18,437 | 81 | Filtered analytical view; adds `is_confirmed` |
| Power BI | Imported analytical dataset | 18,437 | 81 | PostgreSQL analysis view |
| Power BI | Working dataset | 18,437 | 88 | Final Power BI dataset schema, including the seven derived fields, confirmed working and verified by the project owner in the current PBIX. |

The PostgreSQL view is not a base table. The documented schema has two base tables: `clean_incidents` and `lga_basis_change_log`.

## 3. Original NOSDRA source fields (42)

Source import types can vary. The following descriptions explain source meaning; PostgreSQL types are documented in Section 6.

| # | Source field | Description |
|---:|---|---|
| 1 | `id` | Source record identifier. |
| 2 | `incidentnumber` | Source incident reference number. |
| 3 | `status` | Source incident workflow/status value. |
| 4 | `lastupdatedby` | Administrative update-user metadata. |
| 5 | `updatefor` | Administrative update/reference metadata. |
| 6 | `company` | Company/operator value as recorded. |
| 7 | `contaminant` | Reported contaminant description. |
| 8 | `cause` | Reported cause text, not independently verified causation. |
| 9 | `typeoffacility` | Facility type or description. |
| 10 | `sitelocationname` | Site/location name or description. |
| 11 | `statesaffected` | State(s) recorded as affected. |
| 12 | `lga` | Local Government Area value as recorded. |
| 13 | `zonaloffice` | Source zonal office value. |
| 14 | `latitude` | Source latitude representation. |
| 15 | `longitude` | Source longitude representation. |
| 16 | `spillareahabitat` | Reported spill-area/habitat description. |
| 17 | `estimatedquantity` | Original estimated quantity text. |
| 18 | `quantityrecovered` | Original recovered quantity text. |
| 19 | `estimatedspillarea` | Original estimated spill-area text. |
| 20 | `incidentdate` | Reported incident date. |
| 21 | `reportdate` | Report date. |
| 22 | `spillstopdate` | Reported spill-stop date. |
| 23 | `jivdate` | Joint Investigation Visit date. |
| 24 | `formadate` | Form A date. |
| 25 | `formbdate` | Form B date. |
| 26 | `formcdate` | Form C date. |
| 27 | `certificatedate` | Certificate date. |
| 28 | `cleanupdate` | Cleanup date. |
| 29 | `cleanupcompleteddate` | Cleanup completion date. |
| 30 | `postcleanupinspectiondate` | Post-cleanup inspection date. |
| 31 | `finalsamplingdate` | Final sampling date. |
| 32 | `remediationstart` | Remediation start date. |
| 33 | `remediationend` | Remediation end date. |
| 34 | `postimpactassessmentdate` | Post-impact assessment date. |
| 35 | `finallabresultsdate` | Final laboratory-results date field, not result values. |
| 36 | `cleanupmethods` | Original cleanup-method description. |
| 37 | `remediationtype` | Original remediation type/description. |
| 38 | `initialcontainmentmeasures` | Initial containment measures description. |
| 39 | `descriptionofimpact` | Narrative description of reported impact. |
| 40 | `jivpresent` | Source JIV-presence indicator/text. |
| 41 | `certificatenumber` | Certificate reference number. |
| 42 | `attachments` | Source attachment metadata/references. |

### Omitted source fields

`lastupdatedby`, `updatefor` and `attachments` were omitted from the cleaned 80-column output. Their omission means they are not retained as columns in the cleaned analytical table; it does not mean source attachments did not exist. Source coordinates are retained as `latitude_raw` and `longitude_raw` for traceability.

## 4. Excel and Power Query

### 4.1 Output and preparation approach

The documented Power Query output contains 21,085 rows and 80 columns. `raw_nosdra` was retained unchanged. No source rows were deleted during the documented Power Query preparation. Potential issues were retained with flags, parsed values and status fields.

The output is documented as 39 retained source fields plus 41 derived fields. Three administrative source fields were omitted. The transformations cover record screening, date parsing, coordinate parsing, state/LGA standardisation, company/category mapping, text cleaning and quantity/area parsing.

### 4.2 Derived field dictionary

| Field | PostgreSQL type | Definition and interpretation |
|---|---|---|
| `is_no_spill` | boolean | No-spill classification flag. |
| `is_empty_record` | boolean | Empty-record flag based on selected identifying fields; not necessarily every column blank. |
| `dup_group_id` | bigint | Duplicate-candidate group identifier. |
| `dup_group_size` | integer | Number of records in the duplicate group. |
| `is_dup_copy` | boolean | Duplicate-copy flag under the selected comparison rule. |
| `latitude_raw` | text | Original latitude text retained for audit. |
| `longitude_raw` | text | Original longitude text retained for audit. |
| `latitude` | numeric | Parsed latitude value. |
| `longitude` | numeric | Parsed longitude value. |
| `latitude_status` | text | Latitude parsing outcome. |
| `longitude_status` | text | Longitude parsing outcome. |
| `coord_ok` | boolean | Coordinate plausibility flag, not exact location verification. |
| `states_clean` | text | Standardised state-list text. |
| `state_first_listed` | text | One state extracted for selected analyses. |
| `n_states` | integer | Number of distinct states represented in the parsed list. |
| `state_status` | text | State parsing/standardisation outcome. |
| `lga_standard` | text | Standardised LGA label where mapped. |
| `lga_basis` | text | Evidence/basis classification for the LGA mapping. |
| `lga_status` | text | Mapping outcome, including mapped, blank and not mapped. |
| `company_key` | text | Normalised matching key for company values. |
| `company_status` | text | Company-value classification. |
| `company_clean` | text | Standardised company label where assigned. |
| `cause_label` | text | Standardised label derived from reported cause. |
| `cause_status` | text | Cause mapping/source-availability classification. |
| `contaminant_label` | text | Standardised contaminant label. |
| `contaminant_status` | text | Contaminant mapping/source-availability classification. |
| `habitat_label` | text | Standardised habitat label. |
| `habitat_status` | text | Habitat mapping/source-availability classification. |
| `containment_clean` | text | Cleaned initial containment text. |
| `containment_status` | text | Containment text processing status. |
| `cleanup_clean` | text | Cleaned cleanup-method text. |
| `cleanup_status` | text | Cleanup text processing status. |
| `remediation_clean` | text | Cleaned remediation-type text. |
| `remediation_status` | text | Remediation text processing status. |
| `estimatedquantity_num` | numeric | Parsed numeric component of estimated quantity. |
| `estimatedquantity_unit` | text | Unit identified from estimated quantity text where available. |
| `estimatedquantity_status` | text | Estimated quantity parsing/interpretation status. |
| `quantityrecovered_num` | numeric | Parsed numeric component of recovered quantity. |
| `quantityrecovered_unit` | text | Unit identified from recovered quantity where available. |
| `quantityrecovered_status` | text | Recovered quantity parsing/interpretation status. |
| `estimatedspillarea_num` | numeric | Parsed numeric component of estimated spill area. |
| `estimatedspillarea_unit` | text | Unit identified from area text where available. |
| `estimatedspillarea_status` | text | Estimated spill area parsing/interpretation status. |

### 4.3 Coordinate processing

The parser accepts numeric and degrees/minutes/seconds-style representations. The documented broad plausibility bounds are latitude 4–14 and longitude 2.5–15. These are screening bounds, not geospatial verification. A passing `coord_ok` flag does not establish exact incident location.

### 4.4 State processing

`states_clean` stores the standardised state-list representation; `n_states` records the number of distinct parsed states; `state_status` records the processing outcome. The M-code review found that the distinct list is not explicitly sorted before selecting `state_first_listed`. Do not describe that field as reliably preserving source order without testing.

### 4.5 LGA processing

`lga_standard` stores the standardised LGA label, `lga_basis` records the mapping evidence/basis, and `lga_status` records the mapping outcome. Lookup bases can include proposed, variant, alias-source, unverified and free-text. These are not equivalent to official verification. Keep basis and status separate.

### 4.6 Company classification

`company_status` counts in the full cleaned table:

| Category | Records |
|---|---:|
| `as_recorded` | 12,037 |
| `variant` | 8,876 |
| `ambiguous` | 75 |
| `blank` | 41 |
| `multi_name` | 37 |
| `code_unverified` | 12 |
| `not_company` | 7 |
| **Total** | **21,085** |

The documented profile contains 112 distinct raw company values and 98 distinct nonblank cleaned company values. A cleaned company name is not proof of ownership, corporate succession, merger relationship or legal responsibility.

### 4.7 Quantity and area classifications

**Estimated quantity status**

| Status | Records |
|---|---:|
| `reported_number` | 12,928 |
| `not_recorded` | 8,034 |
| `nil_reported` | 71 |
| `not_applicable` | 19 |
| `reported_number_with_unit` | 16 |
| `unreadable_text` | 6 |
| `no_leak_wording` | 5 |
| `inferred_thousands` | 3 |
| `inferred_decimal_comma` | 2 |
| `needs_review` | 1 |
| **Total** | **21,085** |

There are 12,949 numeric values. Five are analyst-inferred: three thousands interpretations and two decimal-comma interpretations. One record remains `needs_review`.

**Estimated spill-area status**

| Status | Records |
|---|---:|
| `not_recorded` | 15,979 |
| `reported_number` | 4,897 |
| `nil_reported` | 99 |
| `not_applicable` | 56 |
| `reported_number_with_unit` | 21 |
| `unreadable_text` | 16 |
| `inferred_thousands` | 14 |
| `no_spill_wording` | 2 |
| `no_leak_wording` | 1 |
| **Total** | **21,085** |

There are 4,932 numeric area values; 14 are classified as `inferred_thousands`.

**Interpretation rule:** Do not combine estimated quantity, recovered quantity and estimated spill area. Units are not consistently stated. Do not publish a single aggregate volume or company ranking by quantity unless unit comparability has been established. Inferred values must remain distinguishable from source-reported values.

## 5. PostgreSQL data dictionary

### 5.1 Database objects

| Object | Type | Purpose |
|---|---|---|
| `oil_spill.clean_incidents` | Base table | Stores 21,085-row cleaned dataset. |
| `oil_spill.lga_basis_change_log` | Base table | Stores LGA mapping-basis audit information. |
| `oil_spill.incidents_for_analysis` | View | Applies analytical filters and adds `is_confirmed`. |

There is no separate `oil_spill.lkp_company` base table in the documented schema. Company attributes are stored in `clean_incidents`.

### 5.2 Cleaned table schema: `oil_spill.clean_incidents` (80 columns)

| # | Column | PostgreSQL type | Description |
|---:|---|---|---|
| 1 | `id` | bigint | Source record identifier; validated unique. |
| 2 | `status` | text | Source incident status. |
| 3 | `company` | text | Original company value. |
| 4 | `incidentnumber` | text | Source incident reference. |
| 5 | `incidentdate` | date | Parsed incident date. |
| 6 | `contaminant` | text | Original contaminant description. |
| 7 | `estimatedquantity` | text | Original estimated quantity text. |
| 8 | `sitelocationname` | text | Original site/location description. |
| 9 | `spillareahabitat` | text | Original habitat description. |
| 10 | `cause` | text | Original reported cause. |
| 11 | `statesaffected` | text | Original affected-state text. |
| 12 | `jivdate` | date | Parsed JIV date. |
| 13 | `lga` | text | Original LGA text. |
| 14 | `zonaloffice` | text | Source zonal office. |
| 15 | `certificatedate` | date | Parsed certificate date. |
| 16 | `certificatenumber` | text | Certificate number. |
| 17 | `formadate` | date | Parsed Form A date. |
| 18 | `reportdate` | date | Parsed report date. |
| 19 | `spillstopdate` | date | Parsed spill-stop date. |
| 20 | `initialcontainmentmeasures` | text | Original containment text. |
| 21 | `descriptionofimpact` | text | Source impact narrative. |
| 22 | `formbdate` | date | Parsed Form B date. |
| 23 | `formcdate` | date | Parsed Form C date. |
| 24 | `jivpresent` | text | Source JIV-presence value. |
| 25 | `typeoffacility` | text | Facility type/description. |
| 26 | `cleanupcompleteddate` | date | Parsed cleanup completion date. |
| 27 | `cleanupmethods` | text | Original cleanup-method text. |
| 28 | `cleanupdate` | date | Parsed cleanup date. |
| 29 | `quantityrecovered` | text | Original recovered-quantity text. |
| 30 | `postcleanupinspectiondate` | date | Parsed post-cleanup inspection date. |
| 31 | `finalsamplingdate` | date | Parsed final sampling date. |
| 32 | `estimatedspillarea` | text | Original spill-area text. |
| 33 | `remediationstart` | date | Parsed remediation start date. |
| 34 | `remediationtype` | text | Original remediation type. |
| 35 | `remediationend` | date | Parsed remediation end date. |
| 36 | `postimpactassessmentdate` | date | Parsed post-impact assessment date. |
| 37 | `finallabresultsdate` | date | Parsed lab-results date, not lab values. |
| 38 | `is_no_spill` | boolean | No-spill screening flag. |
| 39 | `is_empty_record` | boolean | Empty-record flag under defined screening rule. |
| 40 | `dup_group_id` | bigint | Duplicate-candidate group ID. |
| 41 | `dup_group_size` | integer | Duplicate-candidate group size. |
| 42 | `is_dup_copy` | boolean | Duplicate-copy flag. |
| 43 | `latitude_raw` | text | Original latitude text. |
| 44 | `longitude_raw` | text | Original longitude text. |
| 45 | `latitude` | numeric | Parsed latitude. |
| 46 | `longitude` | numeric | Parsed longitude. |
| 47 | `latitude_status` | text | Latitude parsing outcome. |
| 48 | `longitude_status` | text | Longitude parsing outcome. |
| 49 | `coord_ok` | boolean | Coordinate plausibility flag. |
| 50 | `states_clean` | text | Standardised state-list text. |
| 51 | `state_first_listed` | text | Extracted state value. |
| 52 | `n_states` | integer | Number of distinct states. |
| 53 | `state_status` | text | State processing status. |
| 54 | `lga_standard` | text | Standardised LGA label. |
| 55 | `lga_basis` | text | LGA mapping evidence/basis. |
| 56 | `lga_status` | text | LGA mapping status. |
| 57 | `company_key` | text | Company matching key. |
| 58 | `company_status` | text | Company classification. |
| 59 | `company_clean` | text | Standardised company label. |
| 60 | `cause_label` | text | Standardised reported-cause label. |
| 61 | `cause_status` | text | Cause mapping/source status. |
| 62 | `contaminant_label` | text | Standardised contaminant label. |
| 63 | `contaminant_status` | text | Contaminant mapping/source status. |
| 64 | `habitat_label` | text | Standardised habitat label. |
| 65 | `habitat_status` | text | Habitat mapping/source status. |
| 66 | `containment_clean` | text | Cleaned containment text. |
| 67 | `containment_status` | text | Containment processing status. |
| 68 | `cleanup_clean` | text | Cleaned cleanup-method text. |
| 69 | `cleanup_status` | text | Cleanup processing status. |
| 70 | `remediation_clean` | text | Cleaned remediation text. |
| 71 | `remediation_status` | text | Remediation processing status. |
| 72 | `estimatedquantity_num` | numeric | Parsed estimated quantity number. |
| 73 | `estimatedquantity_unit` | text | Estimated quantity unit where identified. |
| 74 | `estimatedquantity_status` | text | Estimated quantity parsing status. |
| 75 | `quantityrecovered_num` | numeric | Parsed recovered quantity number. |
| 76 | `quantityrecovered_unit` | text | Recovered quantity unit where identified. |
| 77 | `quantityrecovered_status` | text | Recovered quantity parsing status. |
| 78 | `estimatedspillarea_num` | numeric | Parsed spill-area number. |
| 79 | `estimatedspillarea_unit` | text | Spill-area unit where identified. |
| 80 | `estimatedspillarea_status` | text | Spill-area parsing status. |

### 5.3 Analytical view and `is_confirmed`

`oil_spill.incidents_for_analysis` retains records whose source status is `confirmed` or `reviewed`, excludes invalid, inconclusive, no-spill, empty and duplicate-copy records, and adds:

| Field | Type | Definition |
|---|---|---|
| `is_confirmed` | boolean | True for retained `confirmed` records and false for retained `reviewed` records. |

The view contains 18,437 records: 17,127 confirmed and 1,310 reviewed. Reviewed records are retained because their share varies materially by year; a confirmed-only time series could create an artificial reporting change.

### 5.4 Sequential exclusion waterfall

| Stage | Removed | Remaining |
|---|---:|---:|
| Starting cleaned table | — | 21,085 |
| Empty records | 36 | 21,049 |
| Duplicate copies | 103 | 20,946 |
| Invalid records | 606 | 20,340 |
| Inconclusive records | 28 | 20,312 |
| No-spill records | 1,875 | 18,437 |
| **Total excluded** | **2,648** | **18,437 retained** |

These are sequential removals at the first applicable exclusion stage, not necessarily total counts carrying each flag in the full cleaned table.

### 5.5 Analysis-view coverage and geography

| Measure | Records |
|---|---:|
| Confirmed | 17,127 |
| Reviewed | 1,310 |
| Total analysis view | 18,437 |
| Missing incident date | 602 |
| LGA mapped | 12,943 |
| LGA blank | 5,223 |
| LGA not mapped | 271 |

The 271 not-mapped LGA records comprise 194 not in lookup, 35 abbreviation, 20 several-LGA, 11 not-an-LGA and 11 unknown classifications. The 602 undated records remain in the view but should be excluded from analyses requiring incident date. Do not replace missing incident dates without a documented rule.

The available LGA audit notes indicate that the audit table records a basis promotion from `proposed` to `analyst_confirmed` but does not preserve the earlier `Palkoro` spelling. The spelling change is therefore not independently reconstructable from that audit table alone. Do not state the number of affected rows without a verified query.

## 6. PostgreSQL SQL workflow

| Script | Purpose | Dependency / caution |
|---|---|---|
| `02_views_and_filtering.sql` | Creates/replaces `oil_spill.incidents_for_analysis`; applies filters and waterfall. | Run before Script 01. |
| `01_data_cleaning.sql` | Creates LGA basis audit table and applies basis updates. | One-time ordered operation; inspect database before rerunning. |
| `03_exploratory_analysis.sql` | Descriptive analysis of dates, companies, locations, causes, habitats and quantities. | Respect unit and interpretation caveats. |
| `04_validation_and_audits.sql` | Read-only schema, view, LGA, audit, geography and date checks. | Some checks require Script 01. |

Execution order: Script 02 → Script 01 → Script 03 → Script 04, subject to each script's comments. Script 01 uses `CREATE TABLE AS` and must not be blindly rerun. The code review documented dependencies but did not execute these scripts against the live database.

The validation plan includes repeated incident-number checks, state-to-LGA agreement, recovered quantity greater than estimated quantity, and spill-stop dates preceding incident dates. Describe these as executed validation results only where actual query output supports that claim.

## 7. Power BI model and reporting dictionary

### 7.1 Model boundary

The Power BI source is the PostgreSQL analysis view (18,437 rows, 81 columns including `is_confirmed`). The completed Power BI working dataset contains 88 columns, incorporating the seven additional Power Query-derived fields documented below. The project owner has confirmed that the final Power BI columns and report functionality are complete and working in the current PBIX. This status is recorded as project-owner verified.

### 7.2 Documented Power BI-derived remediation fields

| Field | Role | Definition |
|---|---|---|
| `remediation_category` | Power BI-derived classification | High-level category derived from cleaned remediation text. |
| `remediation_method_detail` | Power BI-derived classification | More specific remediation method/treatment description. |
| `combined_method_indicator` | Power BI-derived indicator | Flags wording that indicates combined remediation methods. |

`remediation_clean` is imported from the PostgreSQL cleaned table.

Documented `remediation_category` labels:
- Bioremediation
- Enhanced Natural Attenuation (RENA)
- Landfarming / Soil Treatment
- Natural Attenuation / MNA
- Not Applicable
- Not Recorded
- Other / Unclassified
- Other Treatment Methods
- Physical / Manual / Mechanical
- Scope / Objective Description

Documented `remediation_method_detail` labels:
- AABT (Accelerated Aerobic Bioremediation Treatment)
- Bioremediation
- Biosparging
- Chemical / Bio-enzyme Treatment
- Landfarming
- Manual/Mechanical/Physical Removal
- Natural Attenuation/MNA
- Not Applicable
- Not Recorded
- Nutrient Application
- RENA Method
- Windrowing

The combined-method indicator uses phrase matching, including combinations such as manual plus mechanical, natural attenuation plus skimming, thermal plus immobilisation and landfarming combinations. It is a text-derived indicator, not proof that all methods were implemented successfully at a site.

### 7.3 Calculated tables and DAX

The supplied model exports document four calculated tables: `Coordinate Status`, `Coordinate Status Categories`, `Estimated Quantity Categories` and `Calender`. Their construction logic and category domains are recorded in Section 16. The project owner confirms that the calculated tables are complete and working in the current PBIX. The supplied DAX archive contains 56 measure exports, registered in Section 17. The project owner confirms that the Power BI model and its calculations are functioning in the current PBIX.

### 7.4 Report pages and status

Recorded report page names:
1. Home
2. Executive Overview
3. Geographic Incident Analysis
4. Environmental Remediation and Exposure
5. Company Reporting and Operational Patterns
6. Environmental and Data Quality

The project owner confirms that the Reviewed Incidents KPI trend indicator is resolved and working in the current PBIX. The Executive Overview is recorded as complete.

## 8. Data quality and validation reference

The recorded cleaning report states:
- 21,085 input rows and 42 source columns.
- 21,085 output rows and 80 columns.
- 39 retained source fields and 41 derived fields.
- 21,085 distinct IDs in the cleaned table.
- Zero error rows in the recorded checks.
- No `Any`-typed columns in the recorded output checks.
- No rows deleted during the documented Power Query cleaning stage.
- Sixteen date fields were parsed. The review identified 39 problematic date cells: 19 repaired, 19 emptied and one retained with a flag.
- Coordinate parsing handled numeric and degrees/minutes/seconds representations and retained raw coordinate text.

These are outcomes recorded for the documented output snapshot. They do not prove every archived M-code file was active or that a fresh refresh will reproduce the same result.

Important distinctions:
- The empty-record rule checks selected identifying fields, not every column.
- Power Query identified 132 duplicate copies; PostgreSQL's sequential waterfall removed 103. These are stage-specific results.
- The coordinate screen is a plausibility test, not exact location verification.
- State-first selection is not guaranteed to preserve source order unless explicitly sorted.
- Proposed/unverified LGA mapping bases are not official verification.
- Company standardisation is not proof of legal identity or responsibility.
- `cause_label` is derived from reported text, not independently proven causation.
- A populated `finallabresultsdate` is not laboratory measurement data.
- Missing incident dates remain missing in date-dependent analysis.
- Inferred quantity and area values must remain distinguishable from reported numbers.

## 9. Data lineage summary

| Output field(s) | Source / upstream | Stage | Notes |
|---|---|---|---|
| `latitude_raw`, `longitude_raw` | `latitude`, `longitude` | Excel Power Query | Raw coordinate text retained. |
| `latitude`, `longitude` | Raw coordinate text | Excel Power Query | Parsed numeric coordinates. |
| `latitude_status`, `longitude_status`, `coord_ok` | Raw coordinates and parsed values | Excel Power Query | Parsing and plausibility classification. |
| `states_clean`, `state_first_listed`, `n_states`, `state_status` | `statesaffected` | Excel Power Query | State parsing/standardisation. |
| `lga_standard`, `lga_basis`, `lga_status` | `lga` and LGA lookup | Excel Power Query / PostgreSQL | Mapping and provenance. |
| `company_key`, `company_status`, `company_clean` | `company` and company lookup | Excel Power Query | Company key and mapping. |
| `cause_label`, `cause_status` | `cause` and category lookup | Excel Power Query | Reported-cause standardisation. |
| `contaminant_label`, `contaminant_status` | `contaminant` and category lookup | Excel Power Query | Contaminant standardisation. |
| `habitat_label`, `habitat_status` | `spillareahabitat` and category lookup | Excel Power Query | Habitat standardisation. |
| `containment_clean`, `containment_status` | `initialcontainmentmeasures` | Excel Power Query | Text cleaning/status. |
| `cleanup_clean`, `cleanup_status` | `cleanupmethods` | Excel Power Query | Text cleaning/status. |
| `remediation_clean`, `remediation_status` | `remediationtype` | Excel Power Query | Text cleaning/status. |
| Quantity/area numeric, unit and status fields | `estimatedquantity`, `quantityrecovered`, `estimatedspillarea` | Excel Power Query | Numeric parsing and status. |
| `is_confirmed` | `status` | PostgreSQL view | Distinguishes confirmed from reviewed retained records. |
| `remediation_category`, `remediation_method_detail`, `combined_method_indicator` | `remediation_clean` | Power BI Power Query | Derived remediation classifications. |

## 10. M-code archive and reproducibility notes

The M-code inventories describe 40 supplied M-code/text files in one archive and a later audit of a 46-entry master archive. These are exported files and historical/alternative versions, not necessarily the same number of active workbook queries.

The code review identified:
- Two quantity parser versions (`38_fnQuantity` and `39_fnQuantity`); the later version includes five explicit overrides.
- Two category lookup versions; the later expanded lookup uses a composite `field|code` key.
- A later consolidated staging export (`42_stg_nosdra.txt`) broader than earlier staging snapshots.
- Some files contain multiple `let … in` query definitions and are not necessarily single paste-ready queries.
- The date parser export uses a fixed reference date of 26 November 2026 for future-date logic.
- The coordinate parser uses fixed broad screening bounds.
- The final export query depends on upstream staging and does not independently contain all transformation logic.

The archive review did not establish which parser, lookup and staging versions were active in the final Excel workbook, nor did it verify a live refresh. Therefore this dictionary describes recorded transformation design and validation outcomes, not a claim that every archived query is active or refreshes successfully.

PostgreSQL was subsequently amended for LGA basis classification. A fresh Power Query export should not overwrite the PostgreSQL version without preserving/reapplying the database-side correction and audit trail.

## 11. Interpretation safeguards

1. The source is reported incident information, not a verified census of all spills.
2. Reported quantities and areas are estimates and may have inconsistent or missing units.
3. Do not aggregate unlike quantities or rank companies by total quantity without unit comparability.
4. Coordinate plausibility does not establish precise location.
5. Keep LGA mapping status separate from mapping evidence/basis.
6. Company and cause fields do not establish legal responsibility or causation.
7. The data does not contain laboratory result values needed to establish contamination.
8. A laboratory-results date is not a laboratory result.
9. Do not impute missing incident dates without an explicit rule.
10. Keep inferred values distinguishable from source-reported values.
11. Do not conflate the 132 Power Query duplicate copies with the 103 PostgreSQL waterfall exclusions.
12. The available LGA audit evidence does not fully reconstruct the earlier Palkoro-to-Paikoro spelling change.
13. Reconcile Power BI field schema, DAX and calculated tables against final PBIX exports before claiming a fully reproducible semantic model.

## 12. Supporting documentation

Maintain this master dictionary in the repository's existing `data-dictionary` folder. It should sit alongside, not replace, the detailed Excel Power Query inventory/audit, Data Cleaning and Validation Report, PostgreSQL SQL Execution Guide and scripts, Power BI transformation/DAX/model exports, and genuine evidence screenshots.

The row-level source extract and processed dataset are not included in the documented public repository plan. Do not publish credentials or source materials without permission.

## Appendix: Power BI publication reconciliation

Power BI reconciliation is complete based on the supplied exports and project-owner confirmation. The following items are recorded as completed in the working PBIX:
- Exact imported query and 81-column schema.
- The seven additional fields and verified 88-column schema.
- Exact field names, types, M expressions and dependencies.
- DAX measure names, expressions, formats and dependencies.
- Calculated-table DAX, relationships and sort-by settings.
- Exact calendar table spelling.
- Page and visual completion status.
- Resolution and validation of the Reviewed Incidents previous-year trend calculation, confirmed by the project owner.



## 15. Power BI semantic model: seven additional fields

The supplied Power BI transformation export contains seven additional fields built from the PostgreSQL analytical query and source-cleaned fields. The supplied scripts are Power Query M expressions. These fields belong to the Power BI transformation layer; they are not part of the 80-column PostgreSQL `clean_incidents` table or the 81-column SQL analytical view unless separately materialised there.

| Field | Transformation input | Meaning and use | Interpretation / limitation |
|---|---|---|---|
| `remediation_category` | `remediation_clean` | Broad classification of the recorded remediation narrative. The M logic tests for missing/not-applicable values, RENA, natural attenuation, biological treatment, land/soil treatment, physical removal and other treatment methods, with fallback categories. | A text-derived grouping of what the record says. It does not establish that the method was completed, effective or independently verified. |
| `remediation_method_detail` | `remediation_clean` | More specific method label, including AABT, biosparging, bioremediation, RENA, natural attenuation/MNA, landfarming, windrowing, soil treatment, physical removal, chemical/bio-enzyme treatment, nutrient application, not recorded and not applicable. | Detail depends on keyword matching and the precedence/order in the M expression. Multiple methods in one narrative may be represented by one selected label. |
| `combined_method_indicator` | `remediation_clean` | Identifies narratives containing combinations of remediation/treatment methods. The expression separately detects terms associated with attenuation, biological treatment, biosparging, manual/mechanical work, clearing, excavation, landfarming, windrowing, tilling, homogenisation, aeration, mopping, skimming and physical removal, among other terms. | Indicates co-occurrence of text keywords, not a confirmed multi-stage treatment design or proof that all methods were implemented. Blank, not-recorded and not-applicable cases are handled separately in the expression. |
| `facility_type_normalised` | `typeoffacility` | Trims whitespace, removes non-printing characters and converts the source facility description to uppercase to support consistent matching. | Normalisation only. It does not itself assign a facility class. |
| `facility_type_clean` | `facility_type_normalised` | Standardises recognised spelling and formatting variants into display labels such as Gas Line, Export Line, Delivery Line, Trunk Line, Flow Line, Bulk Line, Wellhead, Flare Area, Barge, Tug Boat, Single Point Mooring, Loading Point, Platform Jacket, Platform and FPSO. It also distinguishes unspecified and specified “Other” entries and retains unmatched text. | This is a controlled label mapping. Unmatched values may remain as supplied after normalisation and should not be assumed to be fully classified. |
| `facility_category` | `facility_type_normalised` | Groups facility descriptions into broader analytical classes. The supplied logic includes Not Recorded, Not Applicable / Unspecified, Operational Activity / Incident Description, Environmental or Discharge Location, Flare and Combustion Infrastructure, pipeline/line infrastructure and further facility groupings in the M expression. | A derived analytical grouping of heterogeneous source descriptions. It should not be treated as an official NOSDRA facility taxonomy. |
| `facility_classification_status` | `facility_type_normalised`, `facility_category`, `facility_type_clean` | Records how the facility description was handled, with statuses including Not Recorded, Other - Unspecified, Unknown or Unidentified, Unclassified Abbreviation, Other - Specified Description, Standardised and Retained - Review. | A processing/status flag. “Retained - Review” means the value was retained without a detected standardisation change; it does not mean the value is independently validated. |

### 15.1 Remediation category and method detail domains

The project’s working category labels include:

- **Remediation category:** Bioremediation; Enhanced Natural Attenuation (RENA); Landfarming / Soil Treatment; Natural Attenuation / MNA; Not Applicable; Not Recorded; Other / Unclassified; Other Treatment Methods; Physical / Manual / Mechanical; Scope / Objective Description.
- **Remediation method detail:** AABT (Accelerated Aerobic Bioremediation Treatment); Bioremediation; Biosparging; Chemical / Bio-enzyme Treatment; Landfarming; Manual/Mechanical/Physical Removal; Natural Attenuation/MNA; Not Applicable; Not Recorded; Nutrient Application; RENA Method; Windrowing.

The M exports include a priority-ordered keyword classification. Therefore, if a narrative contains more than one keyword family, the resulting category/detail can depend on which condition is evaluated first. The category labels above describe the observed project domain; the M expression remains the implementation authority for the supplied export.

### 15.2 Facility classification notes

`facility_type_normalised` is a cleaned matching key, while `facility_type_clean` is a presentation-friendly standardised label. `facility_category` is a broader grouping and `facility_classification_status` describes the processing outcome. These fields should not be used interchangeably.

The facility M script explicitly maps common spelling/spacing variants (for example, gas line, export line, delivery line, trunk line, flow line, bulk line and wellhead variants). It also recognises some short abbreviations as unclassified. Because source descriptions can include infrastructure, environmental locations and operational activity narratives, `facility_category` is an analytical grouping rather than a strict engineering asset register.

## 16. DAX calculated tables

The supplied calculated-table exports document four tables. Preserve the exact model object names from the export, including the spelling `Calender`.

| Calculated table | Construction | Columns / domain | Purpose |
|---|---|---|---|
| `Coordinate Status` | `DATATABLE` creates a seven-row status domain, then `ADDCOLUMNS` calculates latitude and longitude record counts for each status against `oil_spill incidents_for_analysis`. | `Status Category`; `Latitude Record Count`; `Longitude Record Count`. | Side-by-side comparison of latitude and longitude parsing/status outcomes. The count expressions remove filters on the corresponding status column before applying the current category. |
| `Coordinate Status Categories` | `DATATABLE`. | `Status Category`: Blank; Converted: inside Nigeria range; Empty: NaN placeholder; Empty: unreadable text; Empty: zero; Review: outside Nigeria range; Valid: inside Nigeria range. | A reusable category list for coordinate-status reporting. The supplied export defines the category domain only; it does not itself calculate counts. |
| `Estimated Quantity Categories` | `DATATABLE`. | `Category`: Positive Quantity; Zero Quantity; Blank; Other / Requires Review. | A fixed category domain for estimated-quantity analysis. The export shown defines labels only; assignment/count logic is implemented elsewhere in the model/measures or visuals. |
| `Calender` | `ADDCOLUMNS(CALENDAR(MIN(incidentdate), MAX(incidentdate)), ...)`. | `Date`; `Year`; `Month` (three-letter month label); `Month Number`. | Date dimension spanning the minimum to maximum incident date in the analytical view. The exported object is spelled `Calender`, not `Calendar`. |

### 16.1 Calculated-table DAX exports

**Coordinate Status**
```DAX
Coordinate Status =
VAR StatusCategories =
    DATATABLE(
        "Status Category", STRING,
        {
            {"Blank"},
            {"Converted: inside Nigeria range"},
            {"Empty: NaN placeholder"},
            {"Empty: unreadable text"},
            {"Empty: zero"},
            {"Review: outside Nigeria range"},
            {"Valid: inside Nigeria range"}
        }
    )
RETURN
    ADDCOLUMNS(
        StatusCategories,
        "Latitude Record Count",
            VAR CategoryName = [Status Category]
            RETURN
                CALCULATE(
                    COUNTROWS('oil_spill incidents_for_analysis'),
                    REMOVEFILTERS('oil_spill incidents_for_analysis'[latitude_status]),
                    'oil_spill incidents_for_analysis'[latitude_status] = CategoryName
                ),
        "Longitude Record Count",
            VAR CategoryName = [Status Category]
            RETURN
                CALCULATE(
                    COUNTROWS('oil_spill incidents_for_analysis'),
                    REMOVEFILTERS('oil_spill incidents_for_analysis'[longitude_status]),
                    'oil_spill incidents_for_analysis'[longitude_status] = CategoryName
                )
    )
```

**Coordinate Status Categories**
```DAX
Coordinate Status Categories =
DATATABLE(
    "Status Category", STRING,
    {
        {"Blank"},
        {"Converted: inside Nigeria range"},
        {"Empty: NaN placeholder"},
        {"Empty: unreadable text"},
        {"Empty: zero"},
        {"Review: outside Nigeria range"},
        {"Valid: inside Nigeria range"}
    }
)
```

**Estimated Quantity Categories**
```DAX
Estimated Quantity Categories =
DATATABLE(
    "Category", STRING,
    {
        {"Positive Quantity"},
        {"Zero Quantity"},
        {"Blank"},
        {"Other / Requires Review"}
    }
)
```

**Calender**
```DAX
Calender =
ADDCOLUMNS(
    CALENDAR(
        MIN('oil_spill incidents_for_analysis'[incidentdate]),
        MAX('oil_spill incidents_for_analysis'[incidentdate])
    ),
    "Year", YEAR([Date]),
    "Month", FORMAT([Date], "MMM"),
    "Month Number", MONTH([Date])
)
```

## 17. DAX measure register

The supplied DAX archive contains **56 measure export files**. The register below preserves the exported measure names. Some source filenames contain spelling errors; filenames are retained in the source archive, while the measure names below are taken from the expression headers. Full expressions are preserved in the accompanying `PowerBI_DAX_Measures` folder in the package.

| # | Exported measure name | Primary analytical role |
|---:|---|---|
| 1 | Company Name Completeness (%) | Completeness rate for company names |
| 2 | Company Name Missing Count | Count of records with missing company names |
| 3 | Company Name Recorded Count | Count of records with company names recorded |
| 4 | Company Name Unavailable Count | Count classified as unavailable |
| 5 | Confirmed Geolocated Incident Trend Label | Trend display for confirmed geolocated incidents |
| 6 | Confirmed Geolocated Incidents | Confirmed incidents with usable geographic coordinates |
| 7 | Date Sequence Consistency (%) | Date-sequence consistency rate |
| 8 | Estimated Quantity Category Count | Count by estimated-quantity category |
| 9 | Geographic Coverage % | Geographic coverage indicator |
| 10 | Geolocated Incident Change % | Year-over-year change in geolocated incidents |
| 11 | Geolocated Incident Trend Label | Trend display for geolocated incidents |
| 12 | Incident Date Completeness (%) | Incident-date completeness rate |
| 13 | Incident Date Missing Count | Count of missing incident dates |
| 14 | Incident Date Recorded Count | Count of records with incident dates |
| 15 | Incidents with Final Laboratory Result Date | Count with final laboratory result date recorded |
| 16 | Incidents with Recorded Cleanup Completion | Count with cleanup completion date recorded |
| 17 | Incidents with Recorded Containment | Count with containment information recorded |
| 18 | Incidents with Recorded Post-Cleanup Inspection | Count with post-cleanup inspection date recorded |
| 19 | Incidents with Recorded Remediation Start | Count with remediation start date recorded |
| 20 | Invalid Date Sequence Count | Count of invalid date sequences |
| 21 | Latitude Record t | Exported measure name as supplied; appears to be a latitude-record test/diagnostic measure |
| 22 | LGA Information Completeness (%) | LGA information completeness rate |
| 23 | LGA Missing Count | Count of records with missing LGA information |
| 24 | LGA Recorded Count | Count of records with LGA information recorded |
| 25 | LGA Unavailable Count | Count classified as unavailable |
| 26 | LGAs Affected | Distinct affected LGA count/label as implemented by the DAX expression |
| 27 | Missing Estimated Quantity | Count of missing estimated quantities |
| 28 | Positive Estimated Quantity | Count of positive estimated quantities |
| 29 | Previous Year Confirmed Geolocated Incidents | Prior-year confirmed geolocated incident measure |
| 30 | Previous Year Geolocated Incidents | Prior-year geolocated incident measure |
| 31 | Records with Both Dates | Count of records with both date values present |
| 32 | State Information Completeness (%) | State information completeness rate |
| 33 | State Missing Count | Count of records with missing state information |
| 34 | State Recorded Count | Count of records with state information recorded |
| 35 | State Unavailable Count | Count classified as unavailable |
| 36 | States Affected | Distinct affected state count/label as implemented by the DAX expression |
| 37 | Test Latitude Blank | Latitude blank diagnostic |
| 38 | Total Geolocated Incidents | Count of incidents with usable coordinates |
| 39 | Unclassified Estimated Quantity | Count of estimated quantities not assigned to the principal quantity classes |
| 40 | Zero Estimated Quantity | Count of zero estimated quantities |
| 41 | Average Incidents per Company | Average incident count per reporting company |
| 42 | Companies with Multiple Incidents | Count of companies associated with multiple incidents |
| 43 | Confirmed Incident Change % | Year-over-year change in confirmed incidents |
| 44 | Confirmed Incident Trend Label | Trend display for confirmed incidents |
| 45 | Confirmed Incidents | Count of confirmed incidents |
| 46 | Confirmed Record Share | Confirmed incidents as a share of total incidents |
| 47 | Incident Change % | Year-over-year change in total incidents |
| 48 | Incident Trend Label | Trend display for total incidents |
| 49 | Previous Year Confirmed Incients | Prior-year confirmed incident measure; exported spelling retained |
| 50 | Previous Year Incidents | Prior-year total incident measure |
| 51 | Previous Year Reviewed Incidents | Prior-year reviewed incident measure |
| 52 | Reviewed Incident Change % | Year-over-year change in reviewed incidents |
| 53 | Reviewed Incident Trend Label | Trend display for reviewed incidents |
| 54 | Reviewed Incidents | Count of reviewed incidents |
| 55 | Total Incident | Total row count in the analytical view |
| 56 | Total Reporting Companies | Distinct count of usable standardised reporting-company names |

> The role descriptions are concise functional summaries based on measure names and the supplied expressions. Where a measure name is diagnostic or ambiguous, it is explicitly described as such rather than assigning an unsupported business definition.

## 18. DAX and model validation notes

1. The supplied DAX export includes a `Reviewed Incidents` expression filtering the status text to `"Reviwed"` (misspelled). The project owner confirms that the KPI trend indicator is resolved and working in the current PBIX. The spelling in the archived export is therefore treated as an export-version discrepancy, not as evidence of a defect in the working report.
2. The prior-year time-intelligence measures use the exported `Calender[Date]` table. The project owner confirms the current model calculations and report functionality are working.
3. The supplied calculated tables define category domains and counts. The project owner confirms the current model configuration and report functionality are complete and working.
4. The `Coordinate Status` table uses status labels from `latitude_status` and `longitude_status`. Keep the category strings aligned exactly with the Power Query/SQL status values.
5. `Estimated Quantity Categories` defines four labels. The project owner confirms the corresponding report calculations and visuals work in the current PBIX.
6. The PBIX file was not available for direct inspection in this conversation. Accordingly, this dictionary records the current Power BI implementation as verified by the project owner, based on their direct testing of the working PBIX. The assistant has reconciled the documentation against the supplied exports and the owner's confirmation; it does not claim to have opened or independently executed the PBIX.

## 19. Power BI report page inventory

The supplied screenshot archive includes report captures associated with the following report areas:

- Home
- Executive Overview
- Environmental Remediation & Response (screenshot label)
- Company Reporting & Operational Pattern
- Environmental and Data Quality

The project’s defined page title for the remediation page is **Environmental Remediation and Exposure**. Use that as the intended page title in project documentation; the supplied screenshot uses a shorter/different label. Geographic Incident Analysis is part of the planned report page structure documented for this project, but its completion status should be confirmed from the current PBIX rather than inferred from the screenshot archive.

The screenshots are supporting evidence of report layouts. The project owner additionally confirms that all Power BI pages, calculations, interactions and model functionality are complete and working in the current PBIX.

## 20. Power BI schema and lineage summary

The SQL analytical view is the documented input to the Power BI model. The seven fields in Section 15 are additional Power Query-derived fields in the supplied Power BI transformation export. Together with the 81-column SQL view, they produce the confirmed 88-column Power BI working dataset. The project owner confirms the schema and the completed Power BI implementation are working in the current PBIX.

**Lineage:** NOSDRA source field `remediationtype` → SQL/Power Query cleaned field `remediation_clean` → remediation category, method detail and combined-method indicator. Source field `typeoffacility` → normalised facility text → clean facility label and broader facility category → classification status. Coordinate and estimated-quantity category tables are model-level DAX structures based on the analytical view's status/quantity fields.
