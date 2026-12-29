// Query: state_values_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    Grouped = Table.Group(Source, {"statesaffected"}, {{"Records", each Table.RowCount(_), Int64.Type}}),
    Shown = Table.AddColumn(Grouped, "Shown", each "[" & (if [statesaffected] = null then "" else [statesaffected]) & "]", type text),
    Result = Table.Sort(Shown, {{"Records", Order.Descending}})
in
    Result
