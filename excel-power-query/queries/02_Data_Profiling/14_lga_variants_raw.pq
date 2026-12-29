// Query: lga_variants_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    Keyed = Table.AddColumn(Source, "Key", each
        if [lga] = null then ""
        else Text.Lower(Text.Select(Text.Trim([lga]), {"a".."z","A".."Z","0".."9"})), type text),
    Grouped = Table.Group(Keyed, {"Key"}, {
        {"Records", each Table.RowCount(_), Int64.Type},
        {"VariantCount", each List.Count(List.Distinct([lga])), Int64.Type},
        {"Variants", each Text.Combine(List.Transform(List.Distinct([lga]), (v) => "[" & (if v = null then "" else v) & "]"), " "), type text}
    }),
    Result = Table.Sort(Table.SelectRows(Grouped, each [VariantCount] > 1), {{"Records", Order.Descending}})
in
    Result
