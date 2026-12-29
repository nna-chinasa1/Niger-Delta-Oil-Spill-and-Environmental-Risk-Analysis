// Query: check_step1_nulls
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Raw = blank_profile_raw,
    Stg = Table.SelectColumns(Table.Profile(stg_nosdra), {"Column","NullCount"}),
    Joined = Table.NestedJoin(Raw, {"Column"}, Stg, {"Column"}, "S", JoinKind.Inner),
    Expanded = Table.ExpandTableColumn(Joined, "S", {"NullCount"}, {"NullAfterStep1"}),
    Selected = Table.SelectColumns(Expanded, {"Column","BlankOrNull","NullAfterStep1"}),
    Result = Table.AddColumn(Selected, "Difference", each [NullAfterStep1] - [BlankOrNull], Int64.Type)
in
    Result
