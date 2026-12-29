// Query: check_step4_coords
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    S = stg_nosdra,
    Rows = List.Combine(
        List.Transform({"latitude", "longitude"}, (c) =>
            let st = Table.Column(S, c & "_status")
            in List.Transform(List.Distinct(st), (k) =>
                [Column = c, Status = k, Records = List.Count(List.Select(st, each _ = k))])
        )
    ) & {[Column = "both", Status = "coord_ok = true", Records = Table.RowCount(Table.SelectRows(S, each [coord_ok] = true))]},
    Result = Table.Sort(Table.FromRecords(Rows), {{"Column", Order.Ascending}, {"Status", Order.Ascending}})
in
    Result
