// Query: fnArea
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

(t as nullable text) as record =>
let
    s = if t = null then null else Text.Trim(Text.Replace(t, "²", "2")),
    k = if s = null then null else Text.Lower(Text.Select(s, {"a".."z","A".."Z","0".."9"})),
    isDigits = (x as text) as logical => Text.Length(x) > 0 and Text.Length(Text.Select(x, {"0".."9"})) = Text.Length(x),
    isPlain = (x as text) as logical =>
        Text.Length(Text.Trim(x)) > 0
        and Text.Length(Text.Select(x, {"0".."9","."})) = Text.Length(x)
        and Text.Length(Text.Select(x, {"0".."9"})) > 0
        and List.Count(Text.Split(x, ".")) <= 2,
    isSci = (x as text) as logical =>
        let p = Text.Split(Text.Lower(x), "e")
        in List.Count(p) = 2 and isPlain(p{0}) and Text.Length(p{1}) > 0
           and (isDigits(p{1}) or ((Text.StartsWith(p{1}, "-") or Text.StartsWith(p{1}, "+")) and isDigits(Text.Range(p{1}, 1)))),
    parts = if s = null then {} else Text.Split(s, ","),
    n = List.Count(parts),
    lastSplit = if n = 0 then {""} else Text.Split(parts{n - 1}, "."),
    isThousands =
        n >= 2
        and isDigits(parts{0}) and Text.Length(parts{0}) <= 3 and not Text.StartsWith(parts{0}, "0")
        and List.AllTrue(List.Transform(List.Range(parts, 1, n - 2), (p) => isDigits(p) and Text.Length(p) = 3))
        and List.Count(lastSplit) <= 2
        and isDigits(lastSplit{0}) and Text.Length(lastSplit{0}) = 3
        and (List.Count(lastSplit) = 1 or isDigits(lastSplit{1})),
    pos = if s = null then -1 else Text.PositionOfAny(s, {"a".."z","A".."Z"}),
    prefix = if s = null then "" else if pos = -1 then s else Text.Trim(Text.Start(s, pos)),
    rest = if s = null or pos = -1 then "" else Text.Lower(Text.Select(Text.Range(s, pos), {"a".."z","A".."Z","0".."9"})),
    unitMap = [ha = "hectares", hectare = "hectares", hectares = "hectares", m2 = "square metres", sqm = "square metres", sqmetre = "square metres", sqmetres = "square metres", squaremetre = "square metres", squaremetres = "square metres", metresquare = "square metres", metersquare = "square metres", metersquared = "square metres", metresquared = "square metres", squarem = "square metres", squaremeter = "square metres", squaremeters = "square metres"],
    unitLabel = if rest = "" then null else Record.FieldOrDefault(unitMap, rest, null),
    result =
        if s = null or s = "" then [a_num = null, a_unit = null, a_status = "not_recorded"]
        else if List.Contains({"nil","nill","none"}, k) then [a_num = null, a_unit = null, a_status = "nil_reported"]
        else if List.Contains({"na","notapplicable"}, k) then [a_num = null, a_unit = null, a_status = "not_applicable"]
        else if isThousands then [a_num = try Number.FromText(Text.Replace(s, ",", ""), "en-US") otherwise null, a_unit = "not stated in the source", a_status = "inferred_thousands"]
        else if Text.Contains(s, ",") then [a_num = null, a_unit = null, a_status = "needs_review"]
        else if isPlain(s) or isSci(s) then [a_num = try Number.FromText(s, "en-US") otherwise null, a_unit = "not stated in the source", a_status = "reported_number"]
        else if unitLabel <> null and isPlain(prefix) then [a_num = try Number.FromText(prefix, "en-US") otherwise null, a_unit = unitLabel, a_status = "reported_number_with_unit"]
        else if k <> null and Text.StartsWith(k, "no") and Text.Contains(k, "leak") then [a_num = null, a_unit = null, a_status = "no_leak_wording"]
        else if k <> null and List.Contains({"nospill", "falsealarm"}, k) then [a_num = null, a_unit = null, a_status = "no_spill_wording"]
        else [a_num = null, a_unit = null, a_status = "unreadable_text"]
in
    result
