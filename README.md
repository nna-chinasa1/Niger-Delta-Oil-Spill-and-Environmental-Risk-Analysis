# Niger Delta Oil Spill and Environmental Risk Analysis

An environmental data analytics project examining reported oil-spill incidents in Nigeria using data from the Nigerian Oil Spill Monitor, maintained by the National Oil Spill Detection and Response Agency (NOSDRA).

The project applies data profiling, data cleaning, validation, PostgreSQL analysis and Power BI reporting to examine reported incident patterns, geographic distribution, operational reporting and environmental response information.

## Project Overview

Oil-spill incident records contain information that can support environmental monitoring and decision-making. However, inconsistent reporting, missing information, duplicated records, classification differences and incomplete geographic data can affect the reliability of analysis.

This project develops a structured analytical workflow for examining these records while preserving their original context, documenting data-quality decisions and distinguishing recorded information from independently verified environmental conditions.

The analysis focuses on the quality, structure and interpretation of reported incident data. It does not claim to independently measure environmental contamination or verify the success of remediation activities.

## Project Objectives

- Assess the completeness, consistency and reliability limitations of reported oil-spill incident records.
- Preserve source information while applying documented data-cleaning and standardisation procedures.
- Identify missing values, duplicate candidates, invalid records, classification inconsistencies and geographic data-quality issues.
- Develop a structured PostgreSQL environment for analytical querying and validation.
- Examine incident patterns, geographic distribution, company reporting and environmental response information.
- Develop a Power BI reporting solution to communicate analytical results.
- Document methodological decisions, assumptions, exceptions and limitations for transparency and reproducibility.

## Data Source

**Source:** Nigerian Oil Spill Monitor  
**Agency:** National Oil Spill Detection and Response Agency (NOSDRA)

The dataset contains reported oil-spill incident records. The information is associated with Joint Investigation Visits (JIVs) and information supplied by oil companies.

The figures below describe the project extract used for this analysis, not the current live record count on the NOSDRA platform.

### Original Dataset

| Dataset attribute | Value |
| --- | --- |
| Original records | 21,085 |
| Original source columns | 42 |
| Records retained during Excel cleaning | 21,085 |
| Record retention during Excel cleaning | 100% |

## Tools and Technologies

| Tool | Application |
| --- | --- |
| Microsoft Excel | Initial data inspection and preparation |
| Power Query (M) | Data profiling, cleaning, standardisation and derived fields |
| PostgreSQL | Data storage, filtering, validation and exploratory analysis |
| pgAdmin 4 | Database administration and SQL execution |
| Power BI | Data modelling, DAX measures and dashboard reporting |
| Git and GitHub | Version control, technical documentation and project publication |

## Analytical Workflow

### 1. Data Profiling and Preparation

The original dataset was inspected to understand its structure, field completeness, data types, unique identifiers and inconsistencies.

The initial extract contained 21,085 records and 42 source columns.

Profiling identified issues including:

- Missing and blank values.
- Inconsistent text entries and placeholder values.
- Variations in company and geographic names.
- Non-numeric entries in quantity fields.
- Invalid or unusual coordinate values.
- Incomplete incident and remediation dates.
- Sparse cleanup, recovery and laboratory-result information.

### 2. Excel and Power Query Data Cleaning

Power Query was used to develop a structured cleaning process while retaining the original source information.

The resulting cleaned dataset contained:

| Attribute | Result |
| --- | --- |
| Records | 21,085 |
| Columns | 80 |
| Retained source fields | 39 |
| Derived fields | 41 |
| Power Query error rows | 0 |
| Distinct incident identifiers | 21,085 |

No records were deleted during the Excel Power Query cleaning stage. Data-quality issues were classified and flagged rather than automatically removed.

The cleaning process included text standardisation, date handling, coordinate parsing, geographic and company-name review, quantity preparation, classification and data-quality indicators.

The 100% record retention rate refers only to the preservation of rows during this cleaning stage. It does not mean every field was complete or every source value was valid.

### 3. PostgreSQL Database and Analytical Filtering

The cleaned dataset was imported into PostgreSQL under the `oil_spill` schema.

The principal cleaned table is:

`oil_spill.clean_incidents`

It contains 21,085 records and 80 columns.

A separate analytical view was developed:

`oil_spill.incidents_for_analysis`

The view contains 18,437 records and 81 columns.

#### Sequential Filtering Results

The following table presents the sequential filtering process. Each excluded record is counted once, at the first filtering reason that applies.

| Filtering stage | Records excluded | Percentage of original dataset | Records remaining |
| --- | ---: | ---: | ---: |
| Initial dataset | 0 | 0.00% | 21,085 |
| Empty records | 36 | 0.17% | 21,049 |
| Duplicate copies | 103 | 0.49% | 20,946 |
| Invalid records | 606 | 2.87% | 20,340 |
| Inconclusive records | 28 | 0.13% | 20,312 |
| No-spill records | 1,875 | 8.89% | 18,437 |
| **Total excluded** | **2,648** | **12.56%** | **-** |
| **Retained for analysis** | **18,437** | **87.44%** | **18,437** |

The analytical view therefore retains 87.44% of the original records, while 12.56% were excluded through the documented filtering process.

#### Analytical View Composition

The final analytical view contains confirmed and reviewed records.

| Classification | Records | Percentage of analytical view |
| --- | ---: | ---: |
| Confirmed | 17,127 | 92.90% |
| Reviewed | 1,310 | 7.10% |
| **Total** | **18,437** | **100.00%** |

Reviewed records were retained rather than automatically discarded.

#### Records Without Incident Dates

A total of 602 records in the analytical view have no incident date.

| Classification | Undated records | Percentage of analytical view |
| --- | ---: | ---: |
| Confirmed | 566 | 3.07% |
| Reviewed | 36 | 0.20% |
| **Total undated** | **602** | **3.27%** |

These records were retained in the analytical view but excluded from analyses requiring a valid incident date.

### 4. Power BI Reporting

The PostgreSQL analytical view was used as the input for the Power BI reporting component.

The imported PostgreSQL view supplied 81 columns. Seven additional Power Query-derived columns were added in Power BI, producing an 88-column working table.

The reporting component includes DAX measures, calculated tables, semantic-model documentation and visual documentation.

The dashboard contains six report pages:

1. Home
2. Executive Overview
3. Geographic Incident Analysis
4. Environmental Response & Remediation
5. Company Reporting and Operational Pattern
6. Environmental and Data Quality

The Power BI documentation includes 56 exported DAX measures, calculated-table definitions, data-model documentation, visual references and transformation logic.

The completed `.pbix` report is available in the repository for download and exploration using Microsoft Power BI Desktop.

## Key Data-Quality Observations

The profiling and cleaning work identified several issues relevant to interpreting the dataset:

- Geographic fields contain missing values and inconsistent location names.
- Company names include spelling variations, abbreviations and entries requiring further verification.
- Estimated quantity fields contain blanks and non-numeric text.
- Cleanup and remediation fields are less complete than core incident-identification fields.
- Several incident dates and operational dates are unavailable.
- Coordinate values require validation before geographic interpretation.

These observations demonstrate why data-quality assessment is essential before using reported incident records for environmental analysis or operational comparisons.

## Data Interpretation and Limitations

This project analyses reported incident records. Its findings should not be interpreted beyond what the available data supports.

1. **Reported information:** Incident records reflect information captured by the source platform and are not independent environmental measurements.
2. **Missing information:** Incomplete fields limit the coverage of some geographic, quantity, cleanup and remediation analyses.
3. **Geographic uncertainty:** Recorded coordinates and geographic mappings require appropriate validation and do not independently establish exact contamination boundaries.
4. **Quantity uncertainty:** Estimated spill quantities are reported values and should not be treated as independently measured quantities.
5. **Remediation evidence:** Recorded cleanup and remediation information does not establish that remediation was completed successfully or that environmental recovery occurred.
6. **Temporal coverage:** Records without valid incident dates cannot contribute to analyses that depend on incident dates.
7. **Classification uncertainty:** Some source categories, names and descriptions require interpretation and should not be treated as universally standardised classifications.

The project does not independently establish soil, surface-water, groundwater, sediment or ecosystem contamination. Such conclusions require appropriate environmental sampling, laboratory analysis and supporting field evidence.

## Repository Structure

```text
Niger-Delta-Oil-Spill-Analysis/
│
├── README.md
│
├── power-bi/
│   ├── dashboard/
│   │   ├── README.md
│   │   ├── DAX_MEASURES.md
│   │   ├── DAX_MEASURE_INDEX.csv
│   │   ├── CALCULATED_TABLES.md
│   │   ├── DATA_MODEL.md
│   │   ├── VISUAL_DOCUMENTATION.md
│   │   └── Niger Delta Oil Spill and Environmental Risk Analysis 2.pbix
│   │
│   └── transformations/
│       ├── POWER_QUERY_TRANSFORMATIONS.md
│       └── POWER_BI_DATA_PREPARATION_AND_SCHEMA_EXTENSION.md
│
├── evidence/
│   ├── README.md
│   ├── Excel-Power-Query/
│   ├── PostgreSQL/
│   └── Power-BI/
│
└── [PostgreSQL SQL folders and other project documentation]
```

The structure above highlights the main project components. Individual SQL and documentation subfolders contain the supporting scripts and materials.

## Project Documentation and Evidence

The repository contains supporting materials for reviewing the different stages of the analysis.

- [Excel Power Query](evidence/Excel-Power-Query/): Cleaning logic, transformation code and supporting evidence.
- [PostgreSQL](evidence/PostgreSQL/): SQL scripts for data cleaning, analytical views, exploratory analysis, validation and audits.
- [Power BI](power-bi/dashboard/): Dashboard documentation, DAX measures, calculated tables, model information and transformation logic.
- [Evidence](evidence/): Screenshots supporting the documented analytical and reporting work.
- **Documentation:** Project methodology, workflow and supporting technical records.

## Accessing the Power BI Dashboard

The Power BI report file is available in the Power BI dashboard folder.

**[Download Niger Delta Oil Spill and Environmental Risk Analysis 2 (.pbix)](power-bi/dashboard/Niger%20Delta%20Oil%20Spill%20and%20Environmental%20Risk%20Analysis%202.pbix)**

Download the `.pbix` file and open it using Microsoft Power BI Desktop to explore the report interactively.

[Dashboard screenshots](evidence/Power-BI/) are available in the Power BI evidence folder.

## Conclusion

This project demonstrates an end-to-end environmental data analytics workflow, from source-data profiling and preparation to relational database analysis, validation and business intelligence reporting.

The analytical filtering process retained 18,437 of the original 21,085 records, representing 87.44% of the dataset. The remaining 12.56% were excluded through documented sequential filtering rules.

By documenting data-quality issues, analytical decisions and interpretation limits, the project provides a transparent approach to examining reported oil-spill incident information and communicating its potential value for environmental monitoring and operational assessment.

## Attribution and Disclaimer

NOSDRA and the Nigerian Oil Spill Monitor are acknowledged as the source institution and platform for the reported incident records.

This is an independent analytical portfolio project. It is not an official NOSDRA publication, does not represent NOSDRA's institutional position and is not endorsed by the agency.

## License

No open-source license has been selected for this repository. Public visibility does not automatically grant permission to reuse its contents.
