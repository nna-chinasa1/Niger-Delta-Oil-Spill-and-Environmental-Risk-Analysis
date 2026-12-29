# NOSDRA Excel Power Query (M)

This repository component contains **60 Power Query M expressions** extracted from the `Niger Delta Oil Spill Analysis.xlsb` workbook. The workbook was used as the source of truth for query definitions.

## What is included

| Directory | Contents |
|---|---|
| `01_Source_and_Staging/` | Source import, staging, cleaned analytical output and export queries |
| `02_Data_Profiling/` | Raw-data profiling and investigation queries |
| `03_Cleaning_Validation/` | Step-level checks, exception reports and final validation queries |
| `04_Date_and_Coordinate_Functions/` | Date and coordinate parsing functions and date-repair audit |
| `05_Geographic_Lookups_and_Functions/` | State, LGA and company lookups and state-cleaning function |
| `06_Category_and_Habitat_Lookups/` | Cause, contaminant and habitat lookup query |
| `07_Reusable_Cleaning_Functions/` | Placeholder, quantity and area functions |

`QUERY_INVENTORY.md` lists all 60 queries and the query references detected in their M expressions. `EXTRACTION_MANIFEST.txt` records the extraction scope and limitations.

## Source data

The source CSV is **not** included. In `01_Source_and_Staging/01_raw_nosdra.pq`, the original machine-specific path was replaced with this placeholder:

```powerquery
C:\PATH\TO\NOSDRA_Oil_Spill_Data.csv
```

Before refreshing the query in Excel, replace the placeholder with the path to your authorised local copy of the source CSV. The source query expects a CSV with the structure specified in its `Csv.Document` call. Do not publish restricted or personally identifying source data.

## Rebuilding the queries in Excel

These `.pq` files contain standalone M expressions, not complete Excel workbooks.

1. Work from a copy of the original workbook, not the only original.
2. Open **Data → Get Data → Launch Power Query Editor**.
3. Create or select the query whose name appears in the first comment line of the relevant `.pq` file.
4. Open **Home → Advanced Editor** and replace the editor contents with the expression in the file, beginning below the comment lines.
5. Recreate queries in dependency order. Start with `raw_nosdra`, then lookup tables and functions, then `stg_nosdra`, downstream output queries, and finally profiling/validation queries as needed.
6. Confirm every referenced query and function exists with the exact name shown in the M code.
7. Update the source CSV path and refresh. Review errors and validation outputs before relying on results.

The `.pq` extension is used to identify plain-text Power Query M files. GitHub can display them as text; they are not installed by double-clicking.

## Query and version policy

- The 60 query definitions were extracted from the uploaded workbook.
- The workbook's definitions are the reference versions for this package. Earlier M-code archives were not allowed to overwrite them.
- The package includes the workbook's `fnQuantity`, `lkp_category`, `stg_nosdra`, `clean_incidents` and `export_clean_incidents` definitions.
- Query expressions were converted from workbook-level `shared QueryName = ...` declarations into standalone expressions suitable for Power Query Advanced Editor.
- The local CSV path in `raw_nosdra` was replaced with a placeholder. Other transformation logic was not intentionally redesigned or rewritten.

## Validation status and limitations

**Extraction and packaging checks passed:** 60 non-empty M files were included, the ZIP archive passed integrity testing, and the query inventory was generated from the extracted set.

**Not yet execution-tested:** extraction does not prove that all queries refresh successfully in Excel, that the external CSV is available, or that validation queries return no exceptions. The dependency list is a navigation aid based on detected references, not a substitute for Power Query Editor's dependency view.

Some transformations contain analyst-defined rules, including quantity overrides and geographic screening ranges. These rules should be interpreted in the context of the project documentation and source evidence; they are not independent verification of reported spill details or locations.

## Scope

This folder documents the **Excel Power Query** part of the wider Niger Delta Oil Spill and Environmental Risk Analysis project. PostgreSQL scripts and Power BI transformations should remain in their own repository sections; they are not part of this 60-query Excel package.
