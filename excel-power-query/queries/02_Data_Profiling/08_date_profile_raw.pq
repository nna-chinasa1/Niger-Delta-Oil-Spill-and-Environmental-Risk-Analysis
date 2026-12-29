// Query: date_profile_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    Today = #date(2026, 11, 26),
    DateCols = {"incidentdate","reportdate","spillstopdate","jivdate","formadate","formbdate","formcdate","certificatedate"},
    Rows = List.Transform(DateCols, (c) =>
        let
            vals = List.Select(Table.Column(Source, c), each _ <> null and Text.Trim(_) <> ""),
            parsed = List.Transform(vals, each try Date.FromText(Text.Trim(_), [Format="yyyy-MM-dd", Culture="en-US"]) otherwise null),
            valid = List.RemoveNulls(parsed)
        in
            [Column = c,
             NonBlank = List.Count(vals),
             Unparseable = List.Count(vals) - List.Count(valid),
             Earliest = if List.Count(valid) = 0 then null else List.Min(valid),
             Latest = if List.Count(valid) = 0 then null else List.Max(valid),
             Before1990 = List.Count(List.Select(valid, each _ < #date(1990,1,1))),
             AfterToday = List.Count(List.Select(valid, each _ > Today))]
    ),
    Result = Table.FromRecords(Rows)
in
    Result
