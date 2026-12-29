// Query: date_repair_log
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    DateCols = {"incidentdate","reportdate","spillstopdate","jivdate","formadate","formbdate","formcdate","certificatedate",
                "cleanupcompleteddate","cleanupdate","postcleanupinspectiondate","finalsamplingdate",
                "remediationstart","remediationend","postimpactassessmentdate","finallabresultsdate"},
    Rows = List.Combine(
        List.Transform(DateCols, (c) =>
            let
                t = Table.SelectColumns(Source, {"id", c}),
                filled = List.Select(Table.ToRecords(t),
                    each Record.Field(_, c) <> null and Text.Trim(Record.Field(_, c)) <> "")
            in
                List.Transform(filled, (r) =>
                    let p = fnParseDate(Record.Field(r, c))
                    in [id = r[id], column = c, original_text = Record.Field(r, c),
                        clean_date = p[date], status = p[status], action = p[action]])
        )
    ),
    All = Table.FromRecords(Rows, type table [id = text, column = text, original_text = text,
                                              clean_date = nullable date, status = text, action = text]),
    Result = Table.SelectRows(All, each [action] <> "none")
in
    Result
