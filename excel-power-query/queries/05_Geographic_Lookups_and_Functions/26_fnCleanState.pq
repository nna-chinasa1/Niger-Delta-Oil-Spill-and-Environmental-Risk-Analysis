// Query: fnCleanState
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

(t as nullable text) as record =>
let
    Codes = lkp_state[state_code],
    Norm = (s as text) as text => Text.Upper(Text.Select(s, {"a".."z", "A".."Z"})),
    NameMap = Record.FromList(Codes, List.Transform(lkp_state[state_name], Norm)),
    ToCode = (p as text) as nullable text =>
        let
            exact = Text.Upper(Text.Trim(p)),
            k = Norm(p)
        in
            if List.Contains(Codes, exact) then exact
            else if Record.HasFields(NameMap, k) then Record.Field(NameMap, k)
            else if k = "FCT" then "FC"
            else null,
    Parts = if t = null then {} else List.Select(List.Transform(Text.Split(t, ","), Text.Trim), each _ <> ""),
    Coded = List.Transform(Parts, (p) =>
        [code = ToCode(p), direct = List.Contains(Codes, Text.Upper(Text.Trim(p)))]),
    Mapped = List.Select(Coded, each [code] <> null),
    Distinct = List.Distinct(List.Transform(Mapped, each [code])),
    Unmapped = List.Count(Coded) - List.Count(Mapped),
    Variant = List.AnyTrue(List.Transform(Mapped, each not [direct])),
    Status =
        if t = null then "Blank"
        else if List.Count(Distinct) = 0 then "Empty: placeholder or unmapped text"
        else if List.Count(Distinct) > 1 then "Multi-state"
        else if Unmapped > 0 then "Mapped (unmapped part dropped)"
        else if List.Count(Mapped) > 1 then "Mapped (repeat removed)"
        else if Variant then "Mapped (variant spelling)"
        else "Mapped (code)"
in
    [states_clean = if List.Count(Distinct) = 0 then null else Text.Combine(List.Sort(Distinct), ","),
     state_first_listed = if List.Count(Distinct) = 0 then null else Distinct{0},
     n_states = List.Count(Distinct),
     status = Status]
