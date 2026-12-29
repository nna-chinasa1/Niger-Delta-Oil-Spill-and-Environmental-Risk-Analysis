// Query: check_step8_habitat_other
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    #"Filtered Rows" = Table.SelectRows(Source, each [habitat_status] = "not_in_lookup"),
    #"Grouped Rows" = Table.Group(#"Filtered Rows", {"spillareahabitat"}, {{"Records", each Table.RowCount(_), Int64.Type}}),
    #"Sorted Rows" = Table.Sort(#"Grouped Rows",{{"Records", Order.Descending}})
in
    #"Sorted Rows"
