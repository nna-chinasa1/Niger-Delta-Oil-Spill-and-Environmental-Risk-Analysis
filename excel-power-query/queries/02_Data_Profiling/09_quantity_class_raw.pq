// Query: quantity_class_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    Tokens = {"na","n/a","none","null","nil","nan","-"},
    Cols = {"estimatedquantity","quantityrecovered","estimatedspillarea"},
    Classify = (v as nullable text) as text =>
        let t = if v = null then "" else Text.Trim(v)
        in
            if t = "" then "1 Blank"
            else if List.Contains(Tokens, Text.Lower(t)) then "2 Placeholder"
            else if Text.Contains(t, ",") then "3 Contains comma"
            else if (try Number.FromText(t, "en-US") otherwise null) <> null then "4 Plain number"
            else "5 Other text",
    Rows = List.Combine(
        List.Transform(Cols, (c) =>
            let
                cls = List.Transform(Table.Column(Source, c), Classify)
            in
                List.Transform(List.Distinct(cls), (k) =>
                    [Column = c, Class = k, Records = List.Count(List.Select(cls, each _ = k))])
        )
    ),
    Result = Table.Sort(Table.FromRecords(Rows), {{"Column", Order.Ascending}, {"Class", Order.Ascending}})
in
    Result
