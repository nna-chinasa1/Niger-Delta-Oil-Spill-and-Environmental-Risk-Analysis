// Query: lga_not_in_lookup
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    S = Table.SelectRows(stg_nosdra, each [lga_status] = "Not in lookup"),
    G = Table.Group(S, {"lga"}, {
        {"Records", each Table.RowCount(_), Int64.Type},
        {"States", each Text.Combine(List.Distinct(List.Transform([states_clean],
            each if _ = null then "(blank)" else _)), " | "), type text}}),
    Result = Table.Sort(G, {{"Records", Order.Descending}})
in
    Result
