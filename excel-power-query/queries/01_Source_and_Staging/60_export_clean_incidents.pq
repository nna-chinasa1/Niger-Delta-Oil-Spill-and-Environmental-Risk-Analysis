// Query: export_clean_incidents
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = clean_incidents,
    DateCols = {"incidentdate","jivdate","certificatedate","formadate","reportdate","spillstopdate","formbdate","formcdate","cleanupcompleteddate","cleanupdate","postcleanupinspectiondate","finalsamplingdate","remediationstart","remediationend","postimpactassessmentdate","finallabresultsdate"},
    AsText = Table.TransformColumns(Source, List.Transform(DateCols, (c) => {c, each if _ = null then null else Date.ToText(_, [Format = "yyyy-MM-dd", Culture = "en-US"]), type text}))
in
    AsText
