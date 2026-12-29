// Query: check_step2_flags
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    S = stg_nosdra,
    Count = (f as function) => Table.RowCount(Table.SelectRows(S, f)),
    Result = #table({"Measure", "Records"}, {
        {"Total rows", Table.RowCount(S)},
        {"is_no_spill = true", Count(each [is_no_spill] = true)},
        {"is_empty_record = true", Count(each [is_empty_record] = true)},
        {"Records in duplicate groups", Count(each [dup_group_id] <> null)},
        {"Duplicate groups", List.Count(List.Distinct(List.RemoveNulls(Table.Column(S, "dup_group_id"))))},
        {"is_dup_copy = true", Count(each [is_dup_copy] = true)},
        {"Copies that are also empty records", Count(each [is_dup_copy] = true and [is_empty_record] = true)}
    })
in
    Result
