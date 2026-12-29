// Query: check_step6_basis
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    S = Table.SelectRows(stg_nosdra, each [lga_status] = "Mapped"),
    Result = Table.Group(S, {"lga_basis"}, {
        {"Records", each Table.RowCount(_), Int64.Type},
        {"LgaNames", each List.Count(List.Distinct([lga_standard])), Int64.Type}})
in
    Result
