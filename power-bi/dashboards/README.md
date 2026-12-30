# Power BI Documentation

This folder documents the Power BI reporting component of the Niger Delta Oil Spill and Environmental Risk Analysis project. It is based on the supplied report-definition package and DAX/supporting-code exports.

## Report Pages Identified

| Order | Page name |
| ---: | --- |
| 1 | `Home` |
| 2 | `Executive Overview` |
| 3 | `Geographic Incident Analysis` |
| 4 | `Environmental Response & Remediation` |
| 5 | `Company Reporting and Operational Pattern` |
| 6 | `Environmental and Data Quality` |

The second page is documented as Executive Overview; the earlier spelling Exeecutive Overview was a typographical error and is not retained as the page name.

## Files in This Folder

- [VISUAL_DOCUMENTATION.md](VISUAL_DOCUMENTATION.md): page-by-page visual types and field references extracted from report JSON.
- [DAX_MEASURES.md](DAX_MEASURES.md): all 56 measure formulas found in the supplied DAX export.
- [CALCULATED_TABLES.md](CALCULATED_TABLES.md): exported calculated-table and category-table definitions.
- [POWER_QUERY_TRANSFORMATIONS.md](POWER_QUERY_TRANSFORMATIONS.md): supporting M-code fragments included in the export archive.
- [POWER_BI_DATA_PREPARATION_AND_SCHEMA_EXTENSION.md](POWER_BI_DATA_PREPARATION_AND_SCHEMA_EXTENSION.md): records the 81-column PostgreSQL input, seven Power BI-derived columns, resulting 88-column table, and the transformation logic for each added field.
- [DATA_MODEL.md](DATA_MODEL.md): semantic-model structure and verification status.

## Interpretation and Limitations

The report analyses reported incident records. It does not independently measure environmental contamination or establish that remediation was successful. Geolocation coverage indicates records with coordinates, not the proportion of land area affected. Recorded containment, remediation and cleanup dates indicate recorded information, not verified completion or environmental recovery.

## Evidence and Validation Status

The project owner has confirmed that the DAX measures and formulas have been evaluated, the semantic-model relationships have been verified, and the active Power Query queries have been checked in Power BI Desktop. The PostgreSQL analysis-view export supplied 81 columns; seven additional Power Query columns were added in Power BI, producing an 88-column working table. The seven additions and their transformation purposes are documented in [POWER_BI_DATA_PREPARATION_AND_SCHEMA_EXTENSION.md](POWER_BI_DATA_PREPARATION_AND_SCHEMA_EXTENSION.md).

## Download the Power BI Report

The complete Power BI report is available for download.

**[Download Niger Delta Oil Spill and Environmental Risk Analysis 2 (.pbix)](Niger%20Delta%20Oil%20Spill%20and%20Environmental%20Risk%20Analysis%202.pbix)**

Download the file and open it using Microsoft Power BI Desktop to explore the report interactively.
