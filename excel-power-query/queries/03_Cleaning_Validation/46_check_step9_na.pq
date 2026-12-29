// Query: check_step9_na
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    #"Filtered Rows" = Table.SelectRows(Source, each [containment_status] = "not_applicable"),
    #"Grouped Rows" = Table.Group(#"Filtered Rows", {"initialcontainmentmeasures"}, {{"Records", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped Rows"
