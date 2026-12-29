// Query: clean_incidents
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = stg_nosdra,
    Trimmed = Table.RemoveColumns(Source, {"attachments", "updatefor", "lastupdatedby"}),
    Typed = Table.TransformColumnTypes(Trimmed, {
        {"id", Int64.Type},
        {"lga_basis", type text}, {"lga_status", type text},
        {"company_key", type text}, {"company_status", type text}, {"company_clean", type text},
        {"cause_status", type text}, {"contaminant_status", type text}, {"habitat_status", type text},
        {"containment_clean", type text}, {"containment_status", type text},
        {"cleanup_clean", type text}, {"cleanup_status", type text},
        {"remediation_clean", type text}, {"remediation_status", type text},
        {"estimatedquantity_num", type number}, {"estimatedquantity_unit", type text}, {"estimatedquantity_status", type text},
        {"quantityrecovered_num", type number}, {"quantityrecovered_unit", type text}, {"quantityrecovered_status", type text},
        {"estimatedspillarea_num", type number}, {"estimatedspillarea_unit", type text}, {"estimatedspillarea_status", type text}
    })
in
    Typed
