// Query: profile_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = Table.Profile(raw_nosdra)
in
    Source
