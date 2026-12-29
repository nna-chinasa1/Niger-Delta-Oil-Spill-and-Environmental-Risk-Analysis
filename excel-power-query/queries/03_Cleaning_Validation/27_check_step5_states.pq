// Query: check_step5_states
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    S = stg_nosdra,
    Grouped = Table.Group(S, {"state_status"}, {{"Records", each Table.RowCount(_), Int64.Type}}),
    Result = Table.Sort(Grouped, {{"state_status", Order.Ascending}})
in
    Result
