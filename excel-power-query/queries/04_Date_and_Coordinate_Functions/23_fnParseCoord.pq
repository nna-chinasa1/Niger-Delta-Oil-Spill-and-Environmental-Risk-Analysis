// Query: fnParseCoord
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

(t as nullable text, axis as text) as record =>
let
    Lo = if axis = "latitude" then 4 else 2.5,
    Hi = if axis = "latitude" then 14 else 15,
    Make = (v as nullable number, st as text) as record => [value = v, status = st],
    Inside = (n as number) as logical => n >= Lo and n <= Hi,
    ParseNum = (s as text) as nullable number => try Number.FromText(s, "en-US") otherwise null,
    Result =
        if t = null or Text.Trim(t) = "" then Make(null, "Blank")
        else
            let
                s = Text.Upper(Text.Trim(t)),
                plain = if s = "NAN" then null else ParseNum(s)
            in
                if s = "NAN" then Make(null, "Empty: NaN placeholder")
                else if plain <> null and not Text.Contains(s, ",") then
                    (if plain = 0 then Make(null, "Empty: zero")
                     else if Inside(plain) then Make(plain, "Valid: inside Nigeria range")
                     else Make(plain, "Review: outside Nigeria range"))
                else if Text.Contains(s, ",") or Text.Contains(s, "PT") then
                    Make(null, "Empty: more than one point or comma")
                else
                    let
                        hasN = Text.Contains(s, "N"),
                        hasE = Text.Contains(s, "E"),
                        letterOk = (axis = "latitude" and not hasE) or (axis = "longitude" and not hasN),
                        cleaned = Text.Combine(List.Transform(Text.ToList(s), (ch) =>
                            if List.Contains({"N", "E", "°", "'", """", ":"}, ch) then " " else ch)),
                        tokens = List.Select(Text.Split(cleaned, " "), each _ <> "" and _ <> "."),
                        nums = List.Transform(tokens, ParseNum),
                        allNum = List.Count(tokens) > 0 and not List.Contains(nums, null)
                    in
                        if hasN and hasE then Make(null, "Empty: unreadable text")
                        else if not letterOk then Make(null, "Empty: hemisphere letter does not match column")
                        else if not allNum then Make(null, "Empty: unreadable text")
                        else if List.Count(tokens) = 1 then
                            (if Text.PositionOf(tokens{0}, ".") > 0 then
                                (let v = nums{0}
                                 in if Inside(v) then Make(v, "Converted: inside Nigeria range")
                                    else Make(v, "Review: outside Nigeria range"))
                             else Make(null, "Empty: unreadable text"))
                        else if List.Count(tokens) = 3 then
                            (let d = nums{0}, m = nums{1}, sc = nums{2}
                             in if d >= 0 and d <= 180 and m >= 0 and m < 60 and sc >= 0 and sc < 60 then
                                    (let v = d + m / 60 + sc / 3600
                                     in if Inside(v) then Make(v, "Converted: inside Nigeria range")
                                        else Make(v, "Review: outside Nigeria range"))
                                else Make(null, "Empty: unreadable text"))
                        else Make(null, "Empty: unreadable text")
in
    Result
