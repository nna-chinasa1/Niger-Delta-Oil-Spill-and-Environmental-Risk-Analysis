// Query: coordinate_classes_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    Bounds = [latitude = {4.0, 14.0}, longitude = {2.5, 15.0}],
    Classify = (c as text, v as nullable text) as text =>
        let
            t = if v = null then "" else Text.Trim(v),
            n = if t = "" then null else (try Number.FromText(t, "en-US") otherwise null),
            b = Record.Field(Bounds, c)
        in
            if t = "" then "1 Blank"
            else if Text.Lower(t) = "nan" then "2 Placeholder (NaN)"
            else if n = null then "3 Text, not a plain number"
            else if n = 0 then "4 Zero"
            else if n >= b{0} and n <= b{1} then "5 Plain number inside Nigeria range"
            else "6 Plain number outside Nigeria range",
    Rows = List.Combine(
        List.Transform({"latitude","longitude"}, (c) =>
            let
                cls = List.Transform(Table.Column(Source, c), (v) => Classify(c, v))
            in
                List.Transform(List.Distinct(cls), (k) =>
                    [Column = c, Class = k, Records = List.Count(List.Select(cls, each _ = k))])
        )
    ),
    Result = Table.Sort(Table.FromRecords(Rows), {{"Column", Order.Ascending}, {"Class", Order.Ascending}})
in
    Result
