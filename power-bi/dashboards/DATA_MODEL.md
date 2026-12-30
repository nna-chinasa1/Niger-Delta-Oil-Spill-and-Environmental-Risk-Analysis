# Power BI data model and verification notes

## Verification status

The project owner has confirmed that the semantic-model relationships have been verified in Power BI Desktop and that the model is in place. The project owner has also confirmed that the DAX measures/formulas have been evaluated and that the active Power Query queries have been checked.

This status reflects the project owner's confirmation of checks performed in Power BI Desktop. The supplied report-definition ZIP includes a `DataModel` binary, but this documentation package does not independently decode that binary or reproduce the complete relationship diagram and query inventory.

## Model references visible in the supplied exports

- Report visuals reference `oil_spill incidents_for_analysis`.
- DAX measures reference columns in `oil_spill incidents_for_analysis`.
- The DAX export references a date table named `Calender` (source spelling retained).
- The DAX export includes coordinate-status and estimated-quantity category tables.
- The report definition contains six report pages.

## Documentation boundary

Relationship configuration and active-query status are recorded as verified by the project owner. The precise cardinality, active/inactive status, cross-filter direction, and full active-query inventory are not reconstructed from the binary or inferred from formula references in this package. For an auditable repository, add a model diagram or relationship inventory and a Power Query Editor query-list capture as evidence if those artifacts are available.
