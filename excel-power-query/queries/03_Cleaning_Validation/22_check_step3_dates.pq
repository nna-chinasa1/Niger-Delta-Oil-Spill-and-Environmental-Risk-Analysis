// Query: check_step3_dates
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    S = stg_nosdra,
    Cols = {"incidentdate","reportdate","spillstopdate","jivdate","formadate","formbdate","formcdate","certificatedate",
            "cleanupcompleteddate","cleanupdate","postcleanupinspectiondate","finalsamplingdate",
            "remediationstart","remediationend","postimpactassessmentdate","finallabresultsdate"},
    Result = Table.FromRecords(List.Transform(Cols, (c) =>
        let col = Table.Column(S, c)
        in [Column = c, NonNull = List.Count(List.RemoveNulls(col)),
            Earliest = List.Min(col), Latest = List.Max(col)]))
in
    Result
