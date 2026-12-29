// Query: company_keys_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    Keyed = Table.AddColumn(Source, "Key", each
        if [company] = null then ""
        else Text.Lower(Text.Select(Text.Trim([company]), {"a".."z","A".."Z","0".."9"})), type text),
    Grouped = Table.Group(Keyed, {"Key"}, {
        {"Records", each Table.RowCount(_), Int64.Type},
        {"Spellings", each List.Count(List.Distinct([company])), Int64.Type},
        {"Variants", each Text.Combine(List.Transform(List.Distinct([company]), (v) => "[" & (if v = null then "" else v) & "]"), " "), type text}
    }),
    Result = Table.Sort(Grouped, {{"Records", Order.Descending}})
in
    Result
