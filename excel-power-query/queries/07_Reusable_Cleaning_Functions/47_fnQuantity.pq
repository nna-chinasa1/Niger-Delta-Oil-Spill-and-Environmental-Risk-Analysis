// Query: fnQuantity
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

(t as nullable text) as record =>
let
    s = if t = null then null else Text.Trim(t),
    k = if s = null then null else Text.Lower(Text.Select(s, {"a".."z","A".."Z","0".."9"})),
    isPlain = (x as text) as logical =>
        Text.Length(Text.Trim(x)) > 0
        and Text.Length(Text.Select(x, {"0".."9","."})) = Text.Length(x)
        and Text.Length(Text.Select(x, {"0".."9"})) > 0
        and List.Count(Text.Split(x, ".")) <= 2,
    pos = if s = null then -1 else Text.PositionOfAny(s, {"a".."z","A".."Z"}),
    prefix = if s = null then "" else if pos = -1 then s else Text.Trim(Text.Start(s, pos)),
    rest = if s = null or pos = -1 then "" else Text.Lower(Text.Select(Text.Range(s, pos), {"a".."z","A".."Z","0".."9"})),
    unitMap = [bbl = "barrels", bbls = "barrels", barrel = "barrels", barrels = "barrels", ltr = "litres", ltrs = "litres", litre = "litres", litres = "litres", kg = "kilograms"],
    unitLabel = if rest = "" then null else Record.FieldOrDefault(unitMap, rest, null),
    overrides = [
        #"3,360" = [num = 3360, unit = "not stated in the source", status = "inferred_thousands"],
        #"1,135" = [num = 1135, unit = "not stated in the source", status = "inferred_thousands"],
        #"5,054.48" = [num = 5054.48, unit = "not stated in the source", status = "inferred_thousands"],
        #"16,5 bbls" = [num = 16.5, unit = "barrels", status = "inferred_decimal_comma"],
        #"0,126" = [num = 0.126, unit = "not stated in the source", status = "inferred_decimal_comma"]
    ],
    ov = if s = null then null else Record.FieldOrDefault(overrides, s, null),
    result =
        if s = null or s = "" then [q_num = null, q_unit = null, q_status = "not_recorded"]
        else if List.Contains({"nil","nill","none"}, k) then [q_num = null, q_unit = null, q_status = "nil_reported"]
        else if List.Contains({"na","notapplicable"}, k) then [q_num = null, q_unit = null, q_status = "not_applicable"]
        else if ov <> null then [q_num = ov[num], q_unit = ov[unit], q_status = ov[status]]
        else if Text.Contains(s, ",") then [q_num = null, q_unit = null, q_status = "needs_review"]
        else if isPlain(s) then [q_num = try Number.FromText(s, "en-US") otherwise null, q_unit = "not stated in the source", q_status = "reported_number"]
        else if unitLabel <> null and isPlain(prefix) then [q_num = try Number.FromText(prefix, "en-US") otherwise null, q_unit = unitLabel, q_status = "reported_number_with_unit"]
        else if k <> null and Text.Contains(k, "leak") and Text.StartsWith(k, "no") then [q_num = null, q_unit = null, q_status = "no_leak_wording"]
        else [q_num = null, q_unit = null, q_status = "unreadable_text"]
in
    result
