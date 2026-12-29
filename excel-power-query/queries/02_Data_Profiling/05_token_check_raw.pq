// Query: token_check_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    Cols = {"contaminant","estimatedquantity","latitude","longitude","statesaffected",
            "spillstopdate","initialcontainmentmeasures","descriptionofimpact",
            "cleanupmethods","quantityrecovered","estimatedspillarea","remediationtype"},
    Tokens = {"na","n/a","none","null","nil","nan","#n/a","n.a","-","--","unknown","not applicable"},
    Rows = List.Combine(
        List.Transform(Cols, (c) =>
            let
                vals = List.Select(Table.Column(Source, c),
                         each _ <> null and List.Contains(Tokens, Text.Lower(Text.Trim(_))))
            in
                List.Transform(List.Distinct(vals), (v) =>
                    [Column = c,
                     Value = v,
                     Records = List.Count(List.Select(vals, each _ = v))])
        )
    ),
    Result = Table.Sort(Table.FromRecords(Rows), {{"Column", Order.Ascending}, {"Records", Order.Descending}})
in
    Result
