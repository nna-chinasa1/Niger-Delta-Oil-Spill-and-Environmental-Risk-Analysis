// Query: lkp_lga
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = #table(type table [key = text, lga_standard = nullable text, basis = text], {
        {"southernijaw","Southern Ijaw","proposed"}, {"souternijaw","Southern Ijaw","variant"},
        {"sourtherijaw","Southern Ijaw","variant"}, {"sourthernijaw","Southern Ijaw","variant"},
        {"ogbaegbemandoni","Ogba/Egbema/Ndoni","official"}, {"onelga","Ogba/Egbema/Ndoni","alias_source"},
        {"ahoadawest","Ahoada West","official"}, {"ahodawest","Ahoada West","variant"},
        {"ahoadaeast","Ahoada East","official"}, {"awelga",null,"unmapped_abbrev"},
        {"emuoha","Emohua","variant"}, {"emohua","Emohua","official"}, {"emouhua","Emohua","variant"},
        {"emohualga","Emohua","variant"},
        {"warrisouthwest","Warri South West","proposed"}, {"warrinorth","Warri North","proposed"},
        {"warrisouth","Warri South","proposed"},
        {"nembe","Nembe","proposed"}, {"ekeremor","Ekeremor","proposed"}, {"brass","Brass","proposed"},
        {"yenagoa","Yenagoa","proposed"}, {"yenegoa","Yenagoa","variant"}, {"ogbia","Ogbia","proposed"},
        {"sagbama","Sagbama","proposed"}, {"kolokumaopokuma","Kolokuma/Opokuma","proposed"},
        {"silga",null,"unmapped_abbrev"}, {"nelga",null,"unmapped_abbrev"},
        {"bonny","Bonny","official"}, {"degema","Degema","official"},
        {"etche","Etche","official"}, {"etchelga","Etche","variant"},
        {"eleme","Eleme","official"}, {"gokana","Gokana","official"},
        {"ikwere","Ikwerre","variant"}, {"ikwerre","Ikwerre","official"}, {"ikwerrelga","Ikwerre","variant"},
        {"akukutoru","Akuku-Toru","official"}, {"asaritoru","Asari-Toru","official"},
        {"obioakpor","Obio/Akpor","official"}, {"abuaodual","Abua/Odual","official"},
        {"ogobolo","Ogu/Bolo","variant"}, {"okrika","Okrika","official"}, {"omumma","Omuma","variant"},
        {"oyigbo","Oyigbo","official"}, {"tai","Tai","official"}, {"andoni","Andoni","official"},
        {"ohajiegbema","Ohaji/Egbema","proposed"}, {"oguta","Oguta","proposed"},
        {"ndokwaeast","Ndokwa East","proposed"}, {"ndokwawest","Ndokwa West","proposed"},
        {"burutu","Burutu","proposed"}, {"ughellisouth","Ughelli South","proposed"},
        {"ughellinorth","Ughelli North","proposed"}, {"sapele","Sapele","proposed"},
        {"isokonorth","Isoko North","proposed"}, {"isokosouth","Isoko South","proposed"},
        {"ethiopewest","Ethiope West","proposed"}, {"ethiopeeast","Ethiope East","proposed"},
        {"okpe","Okpe","proposed"}, {"udu","Udu","proposed"}, {"uvwie","Uvwie","proposed"},
        {"ukwuani","Ukwuani","proposed"}, {"bomadi","Bomadi","proposed"}, {"ikasouth","Ika South","proposed"},
        {"ikpobaokha","Ikpoba-Okha","proposed"}, {"ohionmwon","Orhionmwon","variant"},
        {"etsakowest","Etsako West","proposed"}, {"etsakoeast","Etsako East","proposed"},
        {"ovianortheast","Ovia North-East","proposed"}, {"uhunmwonde","Uhunmwonde","proposed"},
        {"oredo","Oredo","proposed"}, {"akokoedo","Akoko-Edo","proposed"},
        {"ukwawest","Ukwa West","proposed"}, {"ukwawestlga","Ukwa West","variant"},
        {"ibeno","Ibeno","proposed"}, {"easternobolo","Eastern Obolo","proposed"},
        {"ogbaru","Ogbaru","proposed"},
        {"alimosho","Alimosho","proposed"}, {"apapa","Apapa","proposed"}, {"amuwoodofin","Amuwo-Odofin","proposed"},
        {"ilaje","Ilaje","proposed"}, {"ilajelga","Ilaje","variant"},
        {"chikun","Chikun","proposed"}, {"kajuru","Kajuru","proposed"}, {"igabi","Igabi","proposed"},
        {"kauru","Kauru","proposed"}, {"zangonkataf","Zangon Kataf","proposed"},
        {"kwali","Kwali","proposed"}, {"gwagwalada","Gwagwalada","proposed"}, {"abaji","Abaji","proposed"},
        {"gurara","Gurara","proposed"}, {"lapai","Lapai","proposed"}, {"paikoro","Paikoro","proposed"},
        {"muya","Muya","proposed"}, {"moya",null,"unmapped_unknown"},
        {"kogi","Kogi","proposed"}, {"lokoja","Lokoja","proposed"}, {"adavi","Adavi","proposed"},
        {"akko","Akko","proposed"}, {"gusau","Gusau","proposed"},
        {"etcheeberiomumma",null,"unmapped_multi"}, {"one",null,"unmapped_unknown"},
        {"river",null,"unmapped_not_lga"}, {"rivers",null,"unmapped_not_lga"}, {"bayelsa",null,"unmapped_not_lga"},
        {"erhafpsooml133offshore",null,"unmapped_not_lga"}, {"erhafpsooml133",null,"unmapped_not_lga"},
        {"deepoffshore",null,"unmapped_not_lga"}, {"gulfofguineadeepoffshore",null,"unmapped_not_lga"}
    }),
    Verified = {"warrisouthwest","warrinorth","warrisouth","burutu","ughellisouth","ughellinorth","sapele",
                "isokonorth","isokosouth","ethiopewest","ethiopeeast","okpe","udu","uvwie","ukwuani",
                "bomadi","ikasouth","ndokwaeast","ndokwawest","southernijaw","nembe","ekeremor","brass",
                "yenagoa","ogbia","sagbama","kolokumaopokuma","kogi","lokoja","adavi","gusau"},
    Result = Table.FromRecords(
        List.Transform(Table.ToRecords(Source), (r) =>
            if r[basis] = "proposed" and List.Contains(Verified, r[key])
            then Record.TransformFields(r, {"basis", each "official"})
            else r),
        type table [key = text, lga_standard = nullable text, basis = text]),
    #"Added Custom" = Table.AddColumn(Result, "basis_new", each if [lga_standard] = "Gusau" and [basis] = "official" then "analyst_confirmed" else [basis]),
    #"Removed Columns" = Table.RemoveColumns(#"Added Custom",{"basis"}),
    #"Renamed Columns" = Table.RenameColumns(#"Removed Columns",{{"basis_new", "basis"}})
in
    #"Renamed Columns"
