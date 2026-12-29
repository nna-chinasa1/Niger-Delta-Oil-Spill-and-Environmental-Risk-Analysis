// Query: check_step10_estqty_review
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    #"Filtered Rows" = Table.SelectRows(Source, each [estimatedquantity_status] <> "reported_number" and [estimatedquantity_status] <> "not_recorded"),
    #"Grouped Rows" = Table.Group(#"Filtered Rows", {"estimatedquantity", "estimatedquantity_status"}, {{"Records", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped Rows"
