// Query: check_step9_cleanup
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    #"Grouped Rows" = Table.Group(Source, {"cleanup_status"}, {{"Records", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped Rows"
