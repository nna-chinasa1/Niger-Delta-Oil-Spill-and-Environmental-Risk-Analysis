// Query: check_step11_schema
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = Table.SelectColumns(Table.Schema(stg_nosdra), {"Position", "Name", "TypeName"})
in
    Source
