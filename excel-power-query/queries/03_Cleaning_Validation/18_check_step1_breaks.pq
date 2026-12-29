// Query: check_step1_breaks
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Cols = {"descriptionofimpact","sitelocationname","cleanupmethods","remediationtype"},
    CountBreaks = (t as table, c as text) =>
        List.Count(List.Select(Table.Column(t, c),
            each _ <> null and (Text.Contains(_, "#(lf)") or Text.Contains(_, "#(cr)")))),
    Result = Table.FromRecords(List.Transform(Cols, (c) =>
        [Column = c, Before = CountBreaks(raw_nosdra, c), After = CountBreaks(stg_nosdra, c)]))
in
    Result
