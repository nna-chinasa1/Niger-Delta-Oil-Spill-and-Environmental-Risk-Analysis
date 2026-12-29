// Query: check_step10_qrec_review
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    #"Filtered Rows" = Table.SelectRows(Source, each [quantityrecovered_status] <> "reported_number" and [quantityrecovered_status] <> "not_recorded"),
    #"Grouped Rows" = Table.Group(#"Filtered Rows", {"quantityrecovered", "quantityrecovered_status"}, {{"Records", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped Rows"
