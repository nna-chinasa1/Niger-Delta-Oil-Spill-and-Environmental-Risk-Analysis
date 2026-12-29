// Query: fnParseDate
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

(t as nullable text) as record =>
let
    Tokens = {"na","n/a","none","null","nil","nan","-"},
    Cutoff = #date(1990, 1, 1),
    Today = #date(2026, 11, 26),
    IsNum = (s as text) as logical =>
        s <> "" and List.AllTrue(List.Transform(Text.ToList(s), (ch) => ch >= "0" and ch <= "9")),
    Make = (d as nullable date, st as text, a as text) as record => [date = d, status = st, action = a],
    Result =
        if t = null or Text.Trim(t) = "" then Make(null, "Blank", "none")
        else
            let
                s = Text.Trim(t),
                standard = try Date.FromText(s, [Format = "yyyy-MM-dd", Culture = "en-US"]) otherwise null
            in
                if standard <> null then
                    (if standard < Cutoff then Make(null, "Empty: before 1990", "emptied")
                     else if standard > Today then Make(standard, "Valid, after 26 Nov 2026", "kept and flagged")
                     else Make(standard, "Valid", "none"))
                else if List.Contains(Tokens, Text.Lower(s)) then Make(null, "Empty: placeholder text", "emptied")
                else
                    let
                        parts = List.Select(Text.SplitAny(Text.Replace(s, "/", "-"), "- "), each _ <> ""),
                        numeric = List.Count(parts) > 0 and List.AllTrue(List.Transform(parts, IsNum))
                    in
                        if not numeric then Make(null, "Empty: other text", "emptied")
                        else if List.Count(parts) > 3 then Make(null, "Empty: more than one date", "emptied")
                        else if List.Count(parts) = 3 then
                            (if Text.Length(parts{0}) = 4 and Text.Length(parts{1}) <= 2 and Text.Length(parts{2}) <= 2 then
                                (let d = try #date(Number.From(parts{0}), Number.From(parts{1}), Number.From(parts{2})) otherwise null
                                 in if d = null then Make(null, "Empty: not a real calendar date", "emptied")
                                    else if d < Cutoff then Make(null, "Empty: before 1990", "emptied")
                                    else if d > Today then Make(d, "Repaired format, after 26 Nov 2026", "repaired and flagged")
                                    else Make(d, "Repaired format", "repaired"))
                             else if Text.Length(parts{2}) = 4 and Text.Length(parts{0}) <= 2 then
                                Make(null, "Empty: day-first or month-first (ambiguous)", "emptied")
                             else if Text.Length(parts{0}) > 4 then
                                Make(null, "Empty: year with more than four digits", "emptied")
                             else Make(null, "Empty: not a real calendar date", "emptied"))
                        else if List.Count(parts) = 2 and Text.Length(parts{0}) = 4 and Text.Length(parts{1}) = 4 then
                            (let d = try #date(Number.From(parts{0}), Number.From(Text.Start(parts{1}, 2)), Number.From(Text.End(parts{1}, 2))) otherwise null
                             in if d = null then Make(null, "Empty: not a real calendar date", "emptied")
                                else Make(d, "Repaired format (missing hyphen)", "repaired"))
                        else if List.Count(parts) = 2 then Make(null, "Empty: partial date (year and month only)", "emptied")
                        else Make(null, "Empty: other text", "emptied")
in
    Result
