# Project Methodology
## Niger Delta Oil Spill and Environmental Risk Analysis

### 1. Research Design and Data Acquisition

This project applies a quantitative, secondary-data-based analytical approach to examine reported oil spill incidents associated with the Niger Delta. The workflow combines data preparation, database processing, exploratory analysis and dashboard development using Microsoft Excel, Power Query, PostgreSQL and Power BI.

The primary data source is the Nigerian Oil Spill Monitor, maintained by the National Oil Spill Detection and Response Agency (NOSDRA). The source extract used for the project contained 21,085 records and 42 original fields. These fields covered incident identifiers and status, reporting companies, spill causes and contaminants, dates, geographic information, affected environments, estimated and recovered quantities, containment, cleanup and remediation information.

The geographic focus is the Niger Delta. Geographic analysis uses the location information supplied in the source, including state, local government area, site descriptions and coordinates where available. Geographic fields were assessed for completeness and plausibility before being used in analysis.

The project treats the NOSDRA dataset as a record of reported incidents. The analysis does not assume that every source entry has been independently verified or that reported values represent direct environmental measurements. Source values, derived classifications and analytical interpretations are distinguished throughout the workflow.

The principal data-handling principles were preservation of source information, traceability of transformations, consistent classification, validation of analytical outputs and cautious interpretation.

### 2. Data Profiling and Quality Assessment

The initial dataset contained 21,085 records and 42 fields. Profiling examined field structure, completeness, distinct values, repeated records, date formats, geographic fields, quantity fields and the consistency of descriptive categories.

Missing and non-standard entries were not treated as interchangeable. Where relevant, the workflow distinguished blank values, values described as not recorded, nil reports, not-applicable entries and text that could not be interpreted reliably. This distinction was retained in derived status fields so that missing information would not be mistaken for a reported zero.

#### 2.1 Duplicate and record-status assessment

Duplicate assessment in the Power Query stage identified 74 groups containing 206 records, representing 132 additional copies within those groups. A later PostgreSQL filtering stage removed 103 duplicate copies. These figures refer to different processing stages and are not interchangeable.

The PostgreSQL analytical filtering sequence was documented as follows:

| Processing stage | Records removed | Records remaining |
| --- | ---: | ---: |
| Initial source population | — | 21,085 |
| Empty records removed | 36 | 21,049 |
| Duplicate copies removed | 103 | 20,946 |
| Invalid records removed | 606 | 20,340 |
| Inconclusive records removed | 28 | 20,312 |
| No-spill records removed | 1,875 | 18,437 |

The resulting analytical view contained 18,437 records. These filters define the population used by the downstream analysis; they should not be interpreted as a finding that every retained incident has been independently field-verified.

#### 2.2 Date quality

Sixteen date fields were assessed. The recorded profiling identified 39 problematic date cells: 19 were repaired, 19 were cleared where a reliable date could not be retained, and one was retained with a quality flag.

The analytical population included 602 records without an incident date, approximately 3.3% of the 18,437 records. These records require separate treatment in incident-date trend analysis and should not be assigned an invented date.

#### 2.3 Geographic quality

Coordinate text was retained separately from parsed numeric coordinate fields. Parsing and plausibility checks were used to identify values that could not be interpreted or that fell outside expected geographic bounds. These checks support data-quality screening; they do not establish that a coordinate identifies the exact spill location.

State and local government area values were standardised for consistent grouping. Standardisation improves comparability but does not independently verify the source location.

#### 2.4 Quantity and affected-area quality

Estimated quantity, recovered quantity and estimated affected area were handled as separate measures. Their meanings and units may differ, and they should not be combined without a defensible conversion and comparability rule.

The quantity parsing process produced the following statuses:

| Quantity parsing status | Records |
| --- | ---: |
| reported_number | 12,928 |
| not_recorded | 8,034 |
| nil_reported | 71 |
| not_applicable | 19 |
| reported_number_with_unit | 16 |
| unreadable_text | 6 |
| no_leak_wording | 5 |
| inferred_thousands | 3 |
| inferred_decimal_comma | 2 |
| needs_review | 1 |
| **Numeric values produced** | **12,949** |

The estimated-area parsing process produced the following statuses:

| Estimated-area parsing status | Records |
| --- | ---: |
| not_recorded | 15,979 |
| reported_number | 4,897 |
| nil_reported | 99 |
| not_applicable | 56 |
| reported_number_with_unit | 21 |
| unreadable_text | 16 |
| inferred_thousands | 14 |
| no_spill_wording | 2 |
| no_leak_wording | 1 |
| **Numeric values produced** | **4,932** |

Inferred numeric values should remain identifiable as inferred rather than being presented as directly reported measurements. Unreadable and review-required entries should not be silently converted to zero.

### 3. Data Cleaning and Transformation

Initial preparation was carried out in Microsoft Excel and Power Query. The transformations included data-type handling, text standardisation, date parsing, coordinate parsing, quantity and area parsing, and the creation of analytical classification and quality-status fields.

The cleaned structure contained 80 columns: 39 retained source fields and 41 derived or processing fields. Three administrative fields were omitted from the prepared analytical structure: `attachments`, `updatefor` and `lastupdatedby`.

Original coordinate text was retained in `latitude_raw` and `longitude_raw`, alongside parsed numeric coordinate fields. This allowed the original source representation to remain available for review when parsing or plausibility checks raised concerns.

Standardisation and derived fields covered geographic labels, company labels and keys, spill cause, contaminant, habitat, containment, cleanup and remediation descriptions, as well as quantity and affected-area values and their parsing statuses. The derived fields were intended to support consistent grouping and filtering while preserving a route back to source information.

The transformation logic is documented in the project's Power Query M code and SQL scripts. The archived M-code files should be treated as the implementation record for the transformations they contain. Where multiple versions or archived alternatives exist, the version used in the final workbook or model should be confirmed before describing it as the active implementation.

### 4. Database Development and SQL Processing

PostgreSQL was used to store and process the prepared data. The project database is named `niger_delta_oil_spill`, and the working schema is `oil_spill`.

The cleaned table, `oil_spill.clean_incidents`, contained 21,085 records and 80 columns. The analytical view, `oil_spill.incidents_for_analysis`, contained 18,437 records and 81 columns. The view added the `is_confirmed` classification used in the analytical workflow.

Within the analytical view, 17,127 records were classified as confirmed and 1,310 as reviewed. These are dataset status classifications and should be described using the terminology and logic implemented in the SQL rather than treated as independent confirmation of environmental conditions.

SQL work was organised into four functional areas:

1. Data cleaning
2. Views and filtering
3. Exploratory analysis
4. Validation and audits

The documented execution sequence was:

1. `02_views_and_filtering.sql`
2. `01_data_cleaning.sql`
3. `03_exploratory_analysis.sql`
4. `04_validation_and_audits.sql`

The data-cleaning script uses `CREATE TABLE AS`. It should not be rerun blindly against an existing database because doing so may conflict with or replace existing objects depending on the exact statement and database state. Review the script and database state before re-execution.

The SQL files form the project's processing and analysis documentation. Their presence in the repository should not be taken as evidence that every script was re-executed against a live database during final documentation preparation.

### 5. Power BI Data Preparation and Modelling

Power BI uses the PostgreSQL analytical view as the basis for the reporting model, followed by additional model-level preparation. Project working notes record an 88-column Power BI working dataset after additional preparation. The exact definitions of all additional columns should be checked against the final Power BI model and its Power Query steps before being individually documented.

Three remediation-related fields documented during the project are:

- `remediation_category`
- `remediation_method_detail`
- `combined_method_indicator`

The `remediation_category` field groups source descriptions into categories including Bioremediation; Enhanced Natural Attenuation (RENA); Landfarming / Soil Treatment; Natural Attenuation / MNA; Not Applicable; Not Recorded; Other / Unclassified; Other Treatment Methods; Physical / Manual / Mechanical; and Scope / Objective Description.

The `remediation_method_detail` field provides a more specific grouping, including AABT, Bioremediation, Biosparging, Chemical / Bio-enzyme Treatment, Landfarming, Manual/Mechanical/Physical Removal, Natural Attenuation/MNA, Not Applicable, Not Recorded, Nutrient Application, RENA Method and Windrowing.

The `combined_method_indicator` identifies source descriptions that contain combinations of remediation methods. Examples of combinations addressed by the transformation logic include manual and mechanical methods, natural attenuation and skimming, thermal treatment and immobilisation, and landfarming combinations. This is a text-derived indicator. It does not establish that a treatment was implemented successfully or that remediation objectives were achieved.

Project notes also record 56 DAX measures and calculated tables named `Coordinate Status`, `Coordinate Status Categories`, `Estimated Quantity Categories` and `Calender`. The spelling `Calender` is retained here as recorded in the project notes; verify the exact model object name before changing it in repository documentation. Individual measure formulas and calculated-table definitions should be taken from the actual Power BI model rather than reconstructed from names or summary notes.

The planned report pages are:

1. Home
2. Executive Overview
3. Geographic Incident Analysis
4. Environmental Remediation and Exposure
5. Company Reporting and Operational Patterns
6. Environmental and Data Quality

The Executive Overview should not be described as fully complete while the Reviewed Incidents KPI trend indicator remains unresolved. The previous-year reviewed-incident calculation was returning blank and was deferred for further investigation.

### 6. Dashboard Analysis and Interpretation

The dashboard is designed to present the analytical incident population from several complementary perspectives.

#### 6.1 Executive overview

The overview page is intended to summarise the analytical population and key incident indicators. KPI values should be interpreted in the context of the record filters and definitions used to build the analytical view. The unresolved Reviewed Incidents trend indicator must remain clearly identified as incomplete until its calculation is validated.

#### 6.2 Geographic incident analysis

Geographic analysis uses standardised state and local government area fields, supported by coordinates where they pass the project's quality checks. Records with missing, unparseable or questionable coordinates should not be represented as precise mapped locations. Counts by administrative area describe the distribution of records in the dataset and may also reflect differences in reporting and data completeness.

#### 6.3 Environmental remediation and exposure

This page examines recorded habitat and environmental descriptions alongside containment, cleanup and remediation information. These fields describe what is recorded in the source and how those descriptions have been grouped for analysis. They are not independent measurements of contaminant concentration, human exposure, ecological damage or remediation effectiveness.

#### 6.4 Company reporting and operational patterns

Company reporting analysis uses standardised company labels and keys to support grouping. These labels do not independently establish legal identity, ownership, liability or responsibility for an incident. Results should be described as patterns in the available reporting records.

#### 6.5 Environmental and data quality

The data-quality page is intended to make important limitations visible, including missing incident dates, incomplete geographic information, uncertain classifications and quantity or area parsing outcomes. Exposing these conditions helps users interpret the dashboard without treating incomplete information as confirmed absence.

### 7. Validation, Limitations and Responsible Reporting

Validation was considered at the source, transformation, database and reporting stages. Key reconciliation points include:

| Stage | Records | Columns |
| --- | ---: | ---: |
| Original source extract | 21,085 | 42 |
| Excel / Power Query prepared population | 21,085 | 80 |
| PostgreSQL cleaned table | 21,085 | 80 |
| PostgreSQL analytical view | 18,437 | 81 |

The 80-column prepared structure and the 81-column analytical view reflect different stages of the workflow. The analytical view adds the `is_confirmed` field and applies the documented record filters.

Validation considerations include checking record counts across stages, reviewing category mappings against source descriptions, assessing parsed date and coordinate values, and checking numeric parsing statuses. Derived classifications should remain traceable to the source fields and transformation logic that produced them.

The analysis has several limitations:

- The dataset represents reported records and is not a substitute for independent field investigation.
- A total of 602 records in the analytical view have no incident date, limiting their use in incident-date trend analysis.
- Coordinate plausibility checks do not verify the exact incident location.
- Quantity and affected-area entries include missing, nil, not-applicable, inferred and unreadable values. Their units and meanings may not be directly comparable.
- Standardised company labels do not establish legal ownership, liability or responsibility.
- Remediation descriptions and categories do not demonstrate treatment success or environmental recovery.
- The project does not independently measure contaminant concentrations, exposure pathways, ecological damage or remediation effectiveness.

The project therefore supports structured analysis of reported oil spill information, data quality and recorded operational or environmental patterns. Conclusions should remain within the limits of the available dataset and should distinguish source-reported information from derived classifications and analytical interpretation.

### 8. Methodological Summary

The project follows a staged analytical workflow: acquisition of the NOSDRA source extract; data profiling and quality assessment; preparation and transformation in Excel and Power Query; storage, filtering and analysis in PostgreSQL; additional preparation and visual analysis in Power BI; and validation of record counts, classifications and data-quality limitations.

The workflow is designed to improve consistency, traceability and interpretability while retaining the distinction between reported incident information and derived analytical fields. The findings should be understood as analysis of the available reported records, not as independent verification of every incident or a direct measurement of environmental risk at each location.
