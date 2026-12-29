// Query: check_step6_lga
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    S = stg_nosdra,
    Grouped = Table.Group(S, {"lga_status"}, {{"Records", each Table.RowCount(_), Int64.Type}}),
    Result = Table.Sort(Grouped, {{"lga_status", Order.Ascending}})
in
    Result
