// Query: lkp_company
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = #table(
        type table [key = text, company_standard = nullable text, basis = text],
        {
            {"naoc", "NAOC", "variant"},
            {"oando", "OANDO", "variant"},
            {"antan", "ANTAN", "variant"},
            {"apmollerterminals", "AP MOLLER TERMINALS", "variant"},
            {"npscnnpc", "NPSC/NNPC", "multi_name"},
            {"nnpcneol", "NNPC NEOL", "multi_name"},
            {"ppmcnpsc", "PPMC (NPSC)", "multi_name"},
            {"nnpcbelema", "NNPC/BELEMA", "multi_name"},
            {"nnpcantan", "NNPC ANTAN", "multi_name"},
            {"npscnnpcmosimi", "NPSC-NNPC MOSIMI", "multi_name"},
            {"npscnnpcl", "NPSC/NNPCL", "multi_name"},
            {"ihsmtnnigltd", "IHS/MTN NIG LTD", "multi_name"},
            {"mysteryspillreportedbyswiftoilapapa", null, "not_company"},
            {"mrjohnobahagoinlowovillagekachialga", null, "not_company"},
            {"nydkabirugusaulpfosupplied", null, "not_company"},
            {"nnsnavalbase", null, "not_company"},
            {"egbinpowerplant", null, "not_company"},
            {"jagabannupepetrolstation", null, "not_company"},
            {"unknowned", null, "not_company"},
            {"nyd", "NYD", "code_unverified"},
            {"ytd", "ytd", "code_unverified"},
            {"platform", "Platform", "ambiguous"},
            {"first", "FIRST", "ambiguous"}
        }
    )
in
    Source
