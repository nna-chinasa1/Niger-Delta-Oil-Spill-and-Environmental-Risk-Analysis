// Query: check_step11_final
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = [rows = Table.RowCount(clean_incidents), columns = Table.ColumnCount(clean_incidents), rows_with_errors = Table.RowCount(Table.SelectRowsWithErrors(clean_incidents)), distinct_ids = List.Count(List.Distinct(clean_incidents[id])), any_type_columns = List.Count(List.Select(Table.ToRecords(Table.Schema(clean_incidents)), each [TypeName] = "Any.Type"))]
in
    Source
