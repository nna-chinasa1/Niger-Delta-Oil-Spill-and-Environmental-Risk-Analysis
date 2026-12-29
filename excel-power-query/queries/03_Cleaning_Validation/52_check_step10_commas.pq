// Query: check_step10_commas
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    #"Filtered Rows" = Table.SelectRows(Source, each [estimatedquantity_status] = "needs_review"),
    #"Removed Other Columns" = Table.SelectColumns(#"Filtered Rows",{"company", "incidentdate", "estimatedquantity", "descriptionofimpact", "quantityrecovered", "estimatedspillarea"})
in
    #"Removed Other Columns"
