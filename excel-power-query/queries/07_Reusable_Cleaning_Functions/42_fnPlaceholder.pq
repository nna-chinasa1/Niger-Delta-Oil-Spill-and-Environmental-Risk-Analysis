// Query: fnPlaceholder
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

(t as nullable text) as record =>
let
    k = if t = null then null else Text.Lower(Text.Select(t, {"a".."z","A".."Z","0".."9"})),
    status =
        if t = null then "blank"
        else if List.Contains({"nil","none"}, k) then "none_reported"
        else if List.Contains({"na","notapplicable"}, k) then "not_applicable"
        else "as_recorded",
    clean = if status = "none_reported" then "none reported" else if status = "not_applicable" then "not applicable" else t
in
    [clean = clean, status = status]
