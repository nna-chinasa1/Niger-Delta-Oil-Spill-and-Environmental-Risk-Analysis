// Query: check_step8_contaminant_other
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    #"Filtered Rows" = Table.SelectRows(Source, each [contaminant_status] = "not_in_lookup"),
    #"Grouped Rows" = Table.Group(#"Filtered Rows", {"contaminant"}, {{"Records", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped Rows"
