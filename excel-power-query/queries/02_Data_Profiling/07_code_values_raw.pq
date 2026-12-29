// Query: code_values_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    Cols = {"contaminant","cause","spillareahabitat","status"},
    Combined = List.Combine(
        List.Transform(Cols, (c) =>
            let
                g = Table.Group(Source, {c}, {{"Records", each Table.RowCount(_), Int64.Type}})
            in
                List.Transform(Table.ToRecords(g), (r) =>
                    [Column = c, Value = Record.Field(r, c), Records = r[Records]])
        )
    ),
    Result = Table.FromRecords(Combined),
    Sorted = Table.Sort(Result, {{"Column", Order.Ascending}, {"Records", Order.Descending}}),
    Frequent = Table.SelectRows(Sorted, each [Records] >= 20)
in
    Frequent
