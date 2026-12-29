// Query: comma_repair_log
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    #"Filtered Rows" = Table.SelectRows(Source, each Text.StartsWith([estimatedquantity_status], "inferred_")),
    #"Removed Other Columns" = Table.SelectColumns(#"Filtered Rows",{"id", "estimatedquantity", "quantityrecovered", "estimatedspillarea", "estimatedquantity_num", "estimatedquantity_unit", "estimatedquantity_status"}),
    #"Added Custom" = Table.AddColumn(#"Removed Other Columns", "reason", each if [estimatedquantity] = "5,054.48" then "Comma, three digits and a decimal point: the comma is a thousands separator" else if [estimatedquantity_status] = "inferred_thousands" then "Read as a decimal, the estimate would be below the recovered quantity; read as thousands" else if [estimatedquantity] = "0,126" then "A zero before the comma cannot be a thousands separator; read as decimal comma" else "One digit after the comma cannot be a thousands separator; read as decimal comma")
in
    #"Added Custom"
