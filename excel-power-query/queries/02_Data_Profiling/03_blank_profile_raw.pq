// Query: blank_profile_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    Cols = Table.ColumnNames(Source),
    Result = Table.FromRecords(
        List.Transform(Cols, (c) =>
            let
                col = Table.Column(Source, c),
                total = List.Count(col),
                blanks = List.Count(List.Select(col, each _ = null or Text.Trim(_) = "")),
                nonBlank = List.Select(col, each _ <> null and Text.Trim(_) <> "")
            in
                [Column = c,
                 TotalRows = total,
                 BlankOrNull = blanks,
                 PctBlank = Number.Round(blanks / total * 100, 1),
                 DistinctNonBlank = List.Count(List.Distinct(nonBlank))]
        )
    )
in
    Result
