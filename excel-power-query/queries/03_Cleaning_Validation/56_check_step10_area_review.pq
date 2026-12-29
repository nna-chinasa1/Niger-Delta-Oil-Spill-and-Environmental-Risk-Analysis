// Query: check_step10_area_review
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    #"Filtered Rows" = Table.SelectRows(Source, each [estimatedspillarea_status] <> "reported_number" and [estimatedspillarea_status] <> "not_recorded"),
    #"Grouped Rows" = Table.Group(#"Filtered Rows", {"estimatedspillarea", "estimatedspillarea_status"}, {{"Records", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped Rows"
