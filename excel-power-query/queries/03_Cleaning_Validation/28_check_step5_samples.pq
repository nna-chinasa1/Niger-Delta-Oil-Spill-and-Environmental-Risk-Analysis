// Query: check_step5_samples
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    S = stg_nosdra,
    Rows = Table.Group(
        Table.SelectRows(S, each [state_status] <> "Mapped (code)" and [state_status] <> "Blank"),
        {"statesaffected", "states_clean", "state_first_listed", "state_status"},
        {{"Records", each Table.RowCount(_), Int64.Type}}),
    Result = Table.Sort(Rows, {{"state_status", Order.Ascending}, {"Records", Order.Descending}})
in
    Result
