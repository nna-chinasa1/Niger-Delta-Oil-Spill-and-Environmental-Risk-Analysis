// Query: check_step8_contaminant
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    #"Grouped Rows" = Table.Group(Source, {"contaminant_status"}, {{"Records", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped Rows"
