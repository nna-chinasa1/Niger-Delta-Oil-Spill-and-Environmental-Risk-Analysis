# Excel and Power Query

This section documents the preparation of the NOSDRA Oil Spill Monitor extract for analysis.

The source extract contained 21,085 records and 42 columns. Power Query was used to clean text, classify record and data-quality conditions, parse dates and coordinates, standardise selected geographic and company fields, classify categorical values, and extract numeric values from quantity and area fields.

The cleaning output, `clean_incidents`, contained 21,085 rows and 80 columns. The original `raw_nosdra` query was retained unchanged. No records were deleted during the Power Query cleaning stage; potential issues were retained with flags and status fields.

## Data cleaning and validation report

The report describes the transformation sequence, validation results, interpretation decisions, limitations, PostgreSQL analysis population and outstanding reproducibility checks.

[Read the Data Cleaning and Validation Report](validation/Data_Cleaning_Validation_Report.pdf)

The editable Word version is also provided in the validation folder.

## Folder contents

- `queries/`: exported Power Query M-code and related query files.
- `query-inventory/`: inventory, extraction notes, manifest and change history.
- `validation/`: formal cleaning and validation report.

## Reproducibility note

A review of the exported M-code archive identified alternative versions of some functions, lookups and staging queries. The archive review did not establish which versions were active in the final workbook or verify a live refresh. The report therefore distinguishes recorded validation outcomes from code-to-workbook reproducibility, which still requires confirmation.

## Important interpretation limits

- The source contains reported incident records, not a verified census of all spills.
- Coordinates screened against a broad Nigeria bounding box are not proof of exact location.
- LGA mappings have different evidence bases. Proposed and unverified mappings must remain distinguishable from confirmed mappings.
- Reported quantities and areas should not be aggregated without resolving units and comparability.
- Recorded causes and company names are not proof of causation or legal responsibility.
- The dataset does not contain laboratory result values and cannot, by itself, establish contamination.

