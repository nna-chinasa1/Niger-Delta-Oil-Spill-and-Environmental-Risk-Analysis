// Query: check_step10_estqty
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    #"Grouped Rows" = Table.Group(Source, {"estimatedquantity_status"}, {{"Records", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped Rows"
