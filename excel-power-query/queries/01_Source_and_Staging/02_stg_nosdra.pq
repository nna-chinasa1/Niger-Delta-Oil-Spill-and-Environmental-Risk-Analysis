// Query: stg_nosdra
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = raw_nosdra,
    TrimFn = (v as nullable text) as nullable text =>
        if v = null then null
        else let t = Text.Trim(v) in if t = "" then null else t,
    FlatFn = (v as nullable text) as nullable text =>
        if v = null then null
        else Text.Combine(List.Select(Text.SplitAny(v, "#(cr)#(lf)#(tab) "), each _ <> ""), " "),
    #"Trim text and blank to null" = Table.TransformColumns(
        Source,
        List.Transform(Table.ColumnNames(Source), (c) => {c, TrimFn, type nullable text})),
    #"Flatten line breaks" = Table.TransformColumns(
        #"Trim text and blank to null",
        List.Transform({"descriptionofimpact","sitelocationname","cleanupmethods","remediationtype"},
            (c) => {c, FlatFn, type nullable text})),
    #"Flag no spill" = Table.AddColumn(#"Flatten line breaks", "is_no_spill",
        each [contaminant] <> null and Text.Lower([contaminant]) = "no", type logical),
    IdCols = {"incidentnumber","company","incidentdate","statesaffected","lga","sitelocationname","latitude","longitude"},
    #"Flag empty record" = Table.AddColumn(#"Flag no spill", "is_empty_record",
        each List.AllTrue(List.Transform(IdCols, (c) => Record.Field(_, c) = null)), type logical),
    DupKeyCols = List.RemoveItems(Table.ColumnNames(#"Flatten line breaks"), {"id","updatefor","lastupdatedby","attachments"}),
    DupGroups = Table.Group(#"Flatten line breaks", DupKeyCols,
        {{"ids", each List.Sort(List.Transform([id], Number.From)), type list}}),
    DupMulti = Table.SelectRows(DupGroups, each List.Count([ids]) > 1),
    DupRows = List.Combine(List.Transform(Table.ToRecords(DupMulti), (r) =>
        List.Transform(r[ids], (i) =>
            [id = Text.From(i),
             dup_group_id = List.Min(r[ids]),
             dup_group_size = List.Count(r[ids]),
             is_dup_copy = i <> List.Min(r[ids])]))),
    DupTable = Table.FromRecords(DupRows,
        type table [id = text, dup_group_id = Int64.Type, dup_group_size = Int64.Type, is_dup_copy = logical]),
    Joined = Table.NestedJoin(#"Flag empty record", {"id"}, DupTable, {"id"}, "dup", JoinKind.LeftOuter),
    Expanded = Table.ExpandTableColumn(Joined, "dup", {"dup_group_id","dup_group_size","is_dup_copy"}),
    Filled = Table.ReplaceValue(Expanded, null, false, Replacer.ReplaceValue, {"is_dup_copy"}),
    #"Set flag types" = Table.TransformColumnTypes(Filled,
        {{"dup_group_id", Int64.Type}, {"dup_group_size", Int64.Type}, {"is_dup_copy", type logical}}),
    DateCols = {"incidentdate","reportdate","spillstopdate","jivdate","formadate","formbdate","formcdate","certificatedate",
                "cleanupcompleteddate","cleanupdate","postcleanupinspectiondate","finalsamplingdate",
                "remediationstart","remediationend","postimpactassessmentdate","finallabresultsdate"},
    #"Convert dates" = Table.TransformColumns(#"Set flag types",
        List.Transform(DateCols, (c) => {c, (v) => fnParseDate(v)[date], type nullable date})),
    #"Add raw coordinates" = Table.AddColumn(
        Table.AddColumn(#"Convert dates", "latitude_raw", each [latitude], type nullable text),
        "longitude_raw", each [longitude], type nullable text),
    #"Parse coordinates" = Table.AddColumn(
        Table.AddColumn(#"Add raw coordinates", "lat_p", each fnParseCoord([latitude_raw], "latitude")),
        "lon_p", each fnParseCoord([longitude_raw], "longitude")),
    #"Drop old coordinates" = Table.RemoveColumns(#"Parse coordinates", {"latitude", "longitude"}),
    #"Add clean coordinates" = Table.AddColumn(
        Table.AddColumn(
            Table.AddColumn(
                Table.AddColumn(#"Drop old coordinates", "latitude", each [lat_p][value], type nullable number),
                "longitude", each [lon_p][value], type nullable number),
            "latitude_status", each [lat_p][status], type text),
        "longitude_status", each [lon_p][status], type text),
    OkStatuses = {"Valid: inside Nigeria range", "Converted: inside Nigeria range"},
    #"Add coord_ok" = Table.AddColumn(#"Add clean coordinates", "coord_ok",
        each List.Contains(OkStatuses, [latitude_status]) and List.Contains(OkStatuses, [longitude_status]), type logical),
    #"Drop helper columns" = Table.RemoveColumns(#"Add coord_ok", {"lat_p", "lon_p"}),
    #"Parse states" = Table.AddColumn(#"Drop helper columns", "state_p", each fnCleanState([statesaffected])),
    #"Expand states" = Table.ExpandRecordColumn(#"Parse states", "state_p",
        {"states_clean", "state_first_listed", "n_states", "status"},
        {"states_clean", "state_first_listed", "n_states", "state_status"}),
    #"Set state types" = Table.TransformColumnTypes(#"Expand states",
        {{"states_clean", type text}, {"state_first_listed", type text},
         {"n_states", Int64.Type}, {"state_status", type text}}),
    #"Add LGA key" = Table.AddColumn(#"Set state types", "lga_key",
        each if [lga] = null then null
             else Text.Lower(Text.Select([lga], {"a".."z", "A".."Z", "0".."9"})), type nullable text),
    #"Join LGA lookup" = Table.NestedJoin(#"Add LGA key", {"lga_key"}, lkp_lga, {"key"}, "lk", JoinKind.LeftOuter),
    #"Expand LGA lookup" = Table.ExpandTableColumn(#"Join LGA lookup", "lk",
        {"lga_standard", "basis"}, {"lga_standard", "lga_basis"}),
    #"Add LGA status" = Table.AddColumn(#"Expand LGA lookup", "lga_status",
        each if [lga] = null then "Blank"
             else if [lga_standard] <> null then "Mapped"
             else if [lga_basis] = null then "Not in lookup"
             else if [lga_basis] = "unmapped_abbrev" then "Not mapped: abbreviation"
             else if [lga_basis] = "unmapped_multi" then "Not mapped: several LGAs"
             else if [lga_basis] = "unmapped_not_lga" then "Not mapped: not an LGA"
             else "Not mapped: unknown", type text),
    #"Drop LGA key" = Table.RemoveColumns(#"Add LGA status", {"lga_key"}),
    #"Added Custom" = Table.AddColumn(#"Drop LGA key", "Company_key", each Text.Lower(Text.Select([company], {"a".."z","A".."Z","0".."9"}))),
    #"Merged Queries" = Table.NestedJoin(#"Added Custom", {"Company_key"}, lkp_company, {"key"}, "lkp_company", JoinKind.LeftOuter),
    #"Expanded lkp_company" = Table.ExpandTableColumn(#"Merged Queries", "lkp_company", {"company_standard", "basis"}, {"company_standard", "basis"}),
    #"Added Custom1" = Table.AddColumn(#"Expanded lkp_company", "Company status", each if [company] = null then "blank" else if [basis] = null then "as_recorded" else [basis]),
    #"Renamed Columns" = Table.RenameColumns(#"Added Custom1",{{"Company status", "company_status"}, {"Company_key", "company_key"}}),
    #"Added Custom2" = Table.AddColumn(#"Renamed Columns", "company_clean", each if [company] = null then null else if [basis] = null then [company] else [company_standard]),
    #"Removed Columns" = Table.RemoveColumns(#"Added Custom2",{"company_standard", "basis"}),
    #"Added Custom3" = Table.AddColumn(#"Removed Columns", "cause_key", each if [cause] = null then null else "cause|" & [cause]),
    #"Merged Queries1" = Table.NestedJoin(#"Added Custom3", {"cause_key"}, lkp_category, {"key"}, "lkp_category", JoinKind.LeftOuter),
    #"Expanded lkp_category" = Table.ExpandTableColumn(#"Merged Queries1", "lkp_category", {"label", "basis"}, {"label", "basis"}),
    #"Renamed Columns1" = Table.RenameColumns(#"Expanded lkp_category",{{"label", "cause_label"}, {"basis", "cause_basis"}}),
    #"Added Custom4" = Table.AddColumn(#"Renamed Columns1", "cause_status", each if [cause] = null then "blank" else if [cause_basis] <> null then [cause_basis] else if Text.StartsWith(Text.Lower(Text.Trim([cause])), "oth") then "free_text" else "not_in_lookup"),
    #"Added Custom5" = Table.AddColumn(#"Added Custom4", "cause_status.1", each if [cause] = null then "blank" else if [cause_basis] = null then "not_in_lookup" else [cause_basis]),
    #"Removed Columns1" = Table.RemoveColumns(#"Added Custom5",{"cause_status.1", "cause_key", "cause_basis"}),
    #"Added Custom6" = Table.AddColumn(#"Removed Columns1", "contaminant_key", each if [contaminant] = null then null else "contaminant|" & [contaminant]),
    #"Merged Queries2" = Table.NestedJoin(#"Added Custom6", {"contaminant_key"}, lkp_category, {"key"}, "lkp_category", JoinKind.LeftOuter),
    #"Expanded lkp_category1" = Table.ExpandTableColumn(#"Merged Queries2", "lkp_category", {"label", "basis"}, {"label", "basis"}),
    #"Renamed Columns2" = Table.RenameColumns(#"Expanded lkp_category1",{{"label", "contaminant_label"}, {"basis", "contaminant_basis"}}),
    #"Added Custom7" = Table.AddColumn(#"Renamed Columns2", "contaminant_status", each if [contaminant] = null then "blank" else if [contaminant_basis] <> null then [contaminant_basis] else if Text.StartsWith(Text.Lower(Text.Trim([contaminant])), "oth") then "free_text" else if Text.Lower(Text.Trim([contaminant])) = "con" then "unverified" else if Text.StartsWith(Text.Lower(Text.Replace(Text.Trim([contaminant]), " ", "")), "re(") then "unverified" else "not_in_lookup"),
    #"Removed Columns2" = Table.RemoveColumns(#"Added Custom7",{"contaminant_key", "contaminant_basis"}),
    #"Added Custom8" = Table.AddColumn(#"Removed Columns2", "habitat_key", each if [spillareahabitat] = null then null else "spillareahabitat|" & [spillareahabitat]),
    #"Merged Queries3" = Table.NestedJoin(#"Added Custom8", {"habitat_key"}, lkp_category, {"key"}, "lkp_category", JoinKind.LeftOuter),
    #"Expanded lkp_category2" = Table.ExpandTableColumn(#"Merged Queries3", "lkp_category", {"label", "basis"}, {"label", "basis"}),
    #"Renamed Columns3" = Table.RenameColumns(#"Expanded lkp_category2",{{"label", "habitat_label"}, {"basis", "habitat_basis"}}),
    #"Added Custom9" = Table.AddColumn(#"Renamed Columns3", "habitat_status", each if [spillareahabitat] = null then "blank" else if [habitat_basis] <> null then [habitat_basis] else if Text.StartsWith(Text.Lower(Text.Trim([spillareahabitat])), "oth") then "free_text" else "not_in_lookup"),
    #"Removed Columns3" = Table.RemoveColumns(#"Added Custom9",{"habitat_key", "habitat_basis"}),
    #"Added Custom10" = Table.AddColumn(#"Removed Columns3", "containment_ph", each fnPlaceholder([initialcontainmentmeasures])),
    #"Expanded containment_ph" = Table.ExpandRecordColumn(#"Added Custom10", "containment_ph", {"clean", "status"}, {"clean", "status.1"}),
    #"Renamed Columns4" = Table.RenameColumns(#"Expanded containment_ph",{{"clean", "containment_clean"}, {"status.1", "containment_status"}}),
    #"Added Custom11" = Table.AddColumn(#"Renamed Columns4", "cleanup_ph", each fnPlaceholder([cleanupmethods])),
    #"Expanded cleanup_ph" = Table.ExpandRecordColumn(#"Added Custom11", "cleanup_ph", {"clean", "status"}, {"clean", "status.1"}),
    #"Renamed Columns5" = Table.RenameColumns(#"Expanded cleanup_ph",{{"clean", "cleanup_clean"}, {"status.1", "cleanup_status"}}),
    #"Added Custom12" = Table.AddColumn(#"Renamed Columns5", "remediation_ph", each fnPlaceholder([remediationtype])),
    #"Expanded remediation_ph" = Table.ExpandRecordColumn(#"Added Custom12", "remediation_ph", {"clean", "status"}, {"clean", "status.1"}),
    #"Renamed Columns6" = Table.RenameColumns(#"Expanded remediation_ph",{{"clean", "remediation_clean"}, {"status.1", "remediation_status"}}),
    #"Added Custom13" = Table.AddColumn(#"Renamed Columns6", "eq_q", each fnQuantity([estimatedquantity])),
    #"Expanded eq_q" = Table.ExpandRecordColumn(#"Added Custom13", "eq_q", {"q_num", "q_unit", "q_status"}, {"q_num", "q_unit", "q_status"}),
    #"Renamed Columns7" = Table.RenameColumns(#"Expanded eq_q",{{"q_num", "estimatedquantity_num"}, {"q_unit", "estimatedquantity_unit"}, {"q_status", "estimatedquantity_status"}}),
    #"Added Custom14" = Table.AddColumn(#"Renamed Columns7", "qr_r", each fnQuantity([quantityrecovered])),
    #"Expanded qr_r" = Table.ExpandRecordColumn(#"Added Custom14", "qr_r", {"q_num", "q_unit", "q_status"}, {"q_num", "q_unit", "q_status"}),
    #"Renamed Columns8" = Table.RenameColumns(#"Expanded qr_r",{{"q_num", "quantityrecovered_num"}, {"q_unit", "quantityrecovered_unit"}, {"q_status", "quantityrecovered_status"}}),
    #"Added Custom15" = Table.AddColumn(#"Renamed Columns8", "ea_a", each fnArea([estimatedspillarea])),
    #"Expanded ea_a" = Table.ExpandRecordColumn(#"Added Custom15", "ea_a", {"a_num", "a_unit", "a_status"}, {"a_num", "a_unit", "a_status"}),
    #"Renamed Columns9" = Table.RenameColumns(#"Expanded ea_a",{{"a_num", "estimatedspillarea_num"}, {"a_unit", "estimatedspillarea_unit"}, {"a_status", "estimatedspillarea_status"}})
in
    #"Renamed Columns9"
