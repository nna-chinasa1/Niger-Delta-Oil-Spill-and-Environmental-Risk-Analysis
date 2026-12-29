// Query: duplicate_candidates_raw
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    KeyCols = List.RemoveItems(Table.ColumnNames(Source), {"id","updatefor","lastupdatedby","attachments"}),
    Grouped = Table.Group(Source, KeyCols, {
        {"Records", each Table.RowCount(_), Int64.Type},
        {"Ids", each Text.Combine([id], "; "), type text}
    }),
    Dupes = Table.SelectRows(Grouped, each [Records] > 1),
    Result = Table.Sort(
        Table.SelectColumns(Dupes, {"incidentnumber","company","incidentdate","status","Records","Ids"}),
        {{"Records", Order.Descending}, {"incidentnumber", Order.Ascending}})
in
    Result
