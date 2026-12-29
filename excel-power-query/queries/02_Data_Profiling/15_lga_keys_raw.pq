// Query: lga_keys_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    Keyed = Table.AddColumn(Source, "Key", each
        if [lga] = null then ""
        else Text.Lower(Text.Select(Text.Trim([lga]), {"a".."z","A".."Z","0".."9"})), type text),
    Grouped = Table.Group(Keyed, {"Key"}, {
        {"Records", each Table.RowCount(_), Int64.Type},
        {"Spellings", each List.Count(List.Distinct([lga])), Int64.Type},
        {"MostCommonSpelling", each
            let g = Table.Group(_, {"lga"}, {{"n", each Table.RowCount(_), Int64.Type}})
            in Table.Sort(g, {{"n", Order.Descending}}){0}[lga], type text},
        {"States", each Text.Combine(List.Distinct(List.Transform([statesaffected], (s) => if s = null or s = "" then "(blank)" else s)), " | "), type text}
    }),
    Result = Table.Sort(Grouped, {{"Records", Order.Descending}})
in
    Result
