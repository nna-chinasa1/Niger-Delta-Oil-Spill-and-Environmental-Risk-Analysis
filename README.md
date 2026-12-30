# Niger Delta Oil Spill and Environmental Risk Analysis

An end-to-end data analytics project examining reported oil spill incidents in Nigeria using data from the Nigerian Oil Spill Detection and Response Agency (NOSDRA).

The project uses Excel, Power Query, PostgreSQL, and Power BI to prepare, validate, analyse, and visualise oil spill incident data. It focuses on identifying patterns in reported incidents while documenting data-quality issues and limitations that affect interpretation.

## Project Overview

Oil spill records can contain incomplete information, inconsistent reporting formats, duplicate entries, and location or measurement uncertainties. These issues need to be addressed before the data can support meaningful analysis.

This project develops a structured workflow for working with the available incident records, from the original dataset through data preparation and SQL analysis to interactive Power BI reporting.

## Objectives

* Clean and standardise reported incident data.
* Assess data completeness, consistency, and quality.
* Identify duplicate records and questionable entries.
* Standardise geographical and company information where supported by the available evidence.
* Prepare an analytical dataset in PostgreSQL.
* Explore incident patterns using SQL.
* Present findings through Power BI dashboards.
* Document assumptions, validation checks, and analytical limitations.

## Tools Used

| Tool | Purpose |
| :--- | :--- |
| **Microsoft Excel** | Initial data inspection and preparation |
| **Power Query** | Data cleaning, transformation, and validation |
| **PostgreSQL** | Data storage, filtering, and exploratory analysis |
| **pgAdmin 4** | Database management and SQL execution |
| **Power BI** | Data modelling and dashboard development |
| **GitHub** | Project documentation and version control |

## Dataset

**Source:** NOSDRA Oil Spill Monitor

The original dataset contains 21,085 incident records and 42 columns.

The dataset passed through several preparation and analysis stages:

| Stage | Records | Columns |
| :--- | :--- | :--- |
| Original dataset | 21,085 | 42 |
| Power Query output | 21,085 | 80 |
| PostgreSQL cleaned table | 21,085 | 80 |
| PostgreSQL analysis view | 18,437 | 81 |

The Power Query output retains the original records while adding fields used for standardisation, classification, and data-quality assessment.

## Data Cleaning and Preparation

Excel and Power Query were used to prepare the source data for analysis.

The original source query was preserved, and a separate cleaned output was created. Records were not indiscriminately deleted during the cleaning process. Instead, potential issues were identified and classified so they could be reviewed and handled using documented rules.

The main preparation activities included:

* Cleaning text fields and standardising empty values.
* Identifying duplicate records and duplicate incident IDs.
* Parsing and validating date fields.
* Extracting and screening geographical coordinates.
* Standardising state and Local Government Area names.
* Reviewing company-name variations.
* Classifying reported causes, contaminants, and spill-area habitats.
* Identifying placeholder values.
* Parsing reported spill quantities and spill areas.
* Applying final data types and validation checks.

## Data Quality Checks

The validation process examined missing values, inconsistent entries, date errors, geographical coordinates, classification issues, and measurement formats.

Where a value could not be confidently interpreted, it was flagged or retained for review rather than assigned an unsupported value.

The final Power Query output contains 21,085 records and 80 columns, with zero error rows reported during validation.

Detailed transformation notes and validation results are available in the [`excel-power-query/`](./excel-power-query/) directory.

## PostgreSQL Analysis

The cleaned dataset was imported into PostgreSQL for structured querying, filtering, and exploratory analysis.

The database contains two relevant objects:

| Object | Records | Columns |
| :--- | :--- | :--- |
| `oil_spill.clean_incidents` | 21,085 | 80 |
| `oil_spill.incidents_for_analysis` | 18,437 | 81 |

The analysis view applies the project’s inclusion and exclusion criteria. It retains records classified as confirmed or reviewed.

### Analysis Population

The final analysis view contains:

| Classification | Records |
| :--- | :--- |
| Confirmed | 17,127 |
| Reviewed | 1,310 |
| **Total** | **18,437** |

A further 602 records have no incident date. They remain in the analysis population but are excluded from analyses that require a valid incident date.

### Record Filtering

The documented filtering process reduces the original dataset as follows:

| Filtering stage | Records remaining |
| :--- | :--- |
| Initial dataset | 21,085 |
| Empty records excluded | 21,049 |
| Duplicate copies excluded | 20,946 |
| Invalid records excluded | 20,340 |
| Inconclusive records excluded | 20,312 |
| No-spill records excluded | 18,437 |

The duplicate-copy count in this SQL filtering process is different from the duplicate results identified during Power Query preparation. The two figures represent different stages and criteria.

### SQL Scripts

Four SQL scripts support the PostgreSQL workflow:

| File | Description |
| :--- | :--- |
| [`01_data_cleaning.sql`](./postgresql/01_data_cleaning.sql) | Database cleaning and correction operations |
| [`02_views_and_filtering.sql`](./postgresql/02_views_and_filtering.sql) | Analytical view creation and record filtering |
| [`03_exploratory_analysis.sql`](./postgresql/03_exploratory_analysis.sql) | Exploratory queries and descriptive analysis |
| [`04_validation_and_audits.sql`](./postgresql/04_validation_and_audits.sql) | Validation checks and audit queries |

The scripts and database documentation are available in [`postgresql/`](./postgresql/).

## Power BI Dashboards

Power BI was used to develop interactive dashboards from the prepared data.

The dashboards provide a visual way to explore reported oil spill incidents, examine patterns across relevant categories, and communicate information from the analysis.

The reporting work forms the visualisation stage of the project, building on the cleaned dataset and PostgreSQL analysis.

Dashboard files and related documentation are organised in [`power-bi/`](./power-bi/).

## Data Interpretation and Limitations

The source data has limitations that need to be considered when interpreting the results.

* **Incomplete records:** Some incidents have missing dates, locations, company details, or environmental measurements.
* **Uncertain classifications:** Not all reported causes, contaminants, habitats, and administrative locations could be confidently matched to reference categories.
* **Quantity measurements:** Reported quantities do not consistently include measurement units. This limits the reliability of combined volume calculations and comparisons.
* **Spill-area measurements:** Many numerical spill-area values have no stated unit, while other records use different units. A single overall spill-area total or average would therefore be misleading.
* **Geographical screening:** Coordinates were checked against a defined Nigeria bounding box. This check does not independently confirm an incident’s exact location or verify its state or LGA.
* **Reporting coverage:** The dataset represents incidents available through the NOSDRA source. It should not be interpreted as a complete record of every oil spill that has occurred in Nigeria.

To avoid overstating the findings, uncertain values were flagged or retained for review where appropriate. Missing values were not automatically converted to zero, and ambiguous company names were not automatically merged.

These limitations are important when using the analysis to understand environmental conditions or support operational decisions.

## Repository Structure

* 📁 **Niger-Delta-Oil-Spill-and-Environmental-Risk-Analysis/**
  * 📄 [README.md](./README.md)
  * 📁 [excel-power-query/](./excel-power-query/)
    * 📄 [README.md](./excel-power-query/README.md)
    * 📁 [queries/](./excel-power-query/queries/)
    * 📁 [query-inventory/](./excel-power-query/query-inventory/)
    * 📁 [validation/](./excel-power-query/validation/)
      * 📄 [README.md](./excel-power-query/validation/README.md)
      * 📄 [Data_Cleaning_Validation_Report.pdf](./excel-power-query/validation/Data_Cleaning_Validation_Report.pdf)
      * 📄 [Data_Cleaning_Validation_Report.docx](./excel-power-query/validation/Data_Cleaning_Validation_Report.docx)
  * 📁 [postgresql/](./postgresql/)
    * 📄 [README.md](./postgresql/README.md)
    * 📄 [01_data_cleaning.sql](./postgresql/01_data_cleaning.sql)
    * 📄 [02_views_and_filtering.sql](./postgresql/02_views_and_filtering.sql)
    * 📄 [03_exploratory_analysis.sql](./postgresql/03_exploratory_analysis.sql)
    * 📄 [04_validation_and_audits.sql](./postgresql/04_validation_and_audits.sql)
  * 📁 [power-bi/](./power-bi/)
    * 📄 [README.md](./power-bi/README.md)
    * 📁 [transformations/](./power-bi/transformations/)
    * 📁 [dashboards/](./power-bi/dashboards/)
  * 📁 [evidence/](./evidence/)
    * 📁 [excel-power-query/](./evidence/excel-power-query/)
    * 📁 [postgresql/](./evidence/postgresql/)
    * 📁 [power-bi/](./evidence/power-bi/)
  * 📁 [documentation/](./documentation/)
    * 📁 [technical-documentation/](./documentation/technical-documentation/)
    * 📁 [methodology/](./documentation/methodology/)
    * 📁 [data-dictionary/](./documentation/data-dictionary/)

## Project Documentation

Supporting materials are organised within the repository:

* [**Excel and Power Query:**](./excel-power-query/) Transformation queries, query inventory, and validation reports.
* [**PostgreSQL:**](./postgresql/) SQL scripts, filtering logic, exploratory queries, and audit checks.
* [**Power BI:**](./power-bi/) Dashboard files, transformations, and reporting documentation.
* [**Evidence:**](./evidence/) Screenshots and supporting project materials.
* [**Documentation:**](./documentation/) Technical notes, methodology, and data dictionary.

## Conclusion

This project brings together data preparation, database analysis, validation, and visualisation to examine reported oil spill incidents in Nigeria.

Beyond producing analytical summaries and dashboards, the work documents how the source records were handled, how the analysis population was defined, and where data limitations affect interpretation.

The result is a structured and documented approach to analysing reported oil spill data and examining environmental risks.
