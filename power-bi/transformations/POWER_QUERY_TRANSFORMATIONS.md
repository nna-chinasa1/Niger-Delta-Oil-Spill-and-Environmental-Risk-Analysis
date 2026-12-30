# Power Query transformation snippets

The project owner confirms that the active Power Query queries have been checked in Power BI Desktop. The following seven M-code snippets are the supporting transformation expressions present in the supplied export archive. They are reproduced here as code-level documentation; the archive itself is not presented as a complete inventory of every active query in the Power BI file.

## 66_remediation_category.txt

```powerquery
= Table.AddColumn(
        oil_spill_incidents_for_analysis,
        "remediation_category",
        each
            let
                RawValue = try [remediation_clean] otherwise null,

                Method =
                    if RawValue = null then
                        ""
                    else
                        Text.Lower(Text.Trim(Text.From(RawValue))),

                IsNotRecorded =
                    Method = "" or
                    Method = "null" or
                    Method = "none",

                IsNotApplicable =
                    Method = "na" or
                    Method = "n/a" or
                    Text.Contains(Method, "not applicable") or
                    Text.Contains(Method, "no need for remediation"),

                IsRENA =
                    Text.Contains(Method, "rena") or
                    Text.Contains(Method, "enhanced natural attenuation") or
                    Text.Contains(Method, "enhance natural attenuation"),

                IsNatural =
                    Text.Contains(Method, "natural attenuation") or
                    Text.Contains(Method, "mna"),

                IsBioremediation =
                    Text.Contains(Method, "bioremediation") or
                    Text.Contains(Method, "bio-remediation") or
                    Text.Contains(Method, "bio remediation") or
                    Text.Contains(Method, "biological") or
                    Text.Contains(Method, "aabt") or
                    Text.Contains(Method, "accelerated aerobic") or
                    Text.Contains(Method, "biosparging"),

                IsLandTreatment =
                    Text.Contains(Method, "landfarm") or
                    Text.Contains(Method, "land farm") or
                    Text.Contains(Method, "windrow") or
                    Text.Contains(Method, "tilling") or
                    Text.Contains(Method, "homogen"),

                IsPhysical =
                    Text.Contains(Method, "manual") or
                    Text.Contains(Method, "mechanical") or
                    Text.Contains(Method, "excavat") or
                    Text.Contains(Method, "physical removal") or
                    Text.Contains(Method, "mopping") or
                    Text.Contains(Method, "skimming") or
                    Text.Contains(Method, "shoreline cleanup") or
                    Text.Contains(Method, "flushing") or
                    Text.Contains(Method, "washing"),

                IsOtherTreatment =
                    Text.Contains(Method, "chemical") or
                    Text.Contains(Method, "thermal") or
                    Text.Contains(Method, "immobil") or
                    Text.Contains(Method, "bio-enzyme") or
                    Text.Contains(Method, "nutrient") or
                    Text.Contains(Method, "npk") or
                    Text.Contains(Method, "recycl") or
                    Text.Contains(Method, "bulking"),

                Category =
                    if IsNotRecorded then "Not Recorded"
                    else if IsNotApplicable then "Not Applicable"
                    else if IsRENA then "Enhanced Natural Attenuation (RENA)"
                    else if IsNatural then "Natural Attenuation / MNA"
                    else if IsBioremediation then "Bioremediation"
                    else if IsLandTreatment then "Landfarming / Soil Treatment"
                    else if IsPhysical then "Physical / Manual / Mechanical"
                    else if IsOtherTreatment then "Other Treatment Methods"
                    else if Text.Contains(Method, "aesthetic") then "Scope / Objective Description"
                    else "Other / Unclassified"
            in
                Category,
        type text
    )
```

## 67_remediation_method_datail.txt

```powerquery
= Table.AddColumn(
        #"Added Custom",
        "remediation_method_detail",
        each
            let
                RawValue = try [remediation_clean] otherwise null,

                Method =
                    if RawValue = null then
                        ""
                    else
                        Text.Lower(Text.Trim(Text.From(RawValue))),

                IsNotRecorded =
                    Method = "" or
                    Method = "null" or
                    Method = "none",

                IsNotApplicable =
                    Method = "na" or
                    Method = "n/a" or
                    Text.Contains(Method, "not applicable") or
                    Text.Contains(Method, "no need for remediation"),

                IsRENA =
                    Text.Contains(Method, "rena") or
                    Text.Contains(Method, "enhanced natural attenuation") or
                    Text.Contains(Method, "enhance natural attenuation"),

                IsAABT =
                    Text.Contains(Method, "aabt") or
                    Text.Contains(Method, "accelerated aerobic"),

                IsBiosparging =
                    Text.Contains(Method, "biosparging"),

                IsBioremediation =
                    Text.Contains(Method, "bioremediation") or
                    Text.Contains(Method, "bio-remediation") or
                    Text.Contains(Method, "bio remediation") or
                    Text.Contains(Method, "biological"),

                IsNatural =
                    Text.Contains(Method, "natural attenuation") or
                    Text.Contains(Method, "mna"),

                IsLandfarming =
                    Text.Contains(Method, "landfarm") or
                    Text.Contains(Method, "land farm"),

                IsWindrowing =
                    Text.Contains(Method, "windrow"),

                IsSoilTreatment =
                    Text.Contains(Method, "tilling") or
                    Text.Contains(Method, "homogen") or
                    Text.Contains(Method, "aeration") or
                    Text.Contains(Method, "bulking"),

                IsPhysical =
                    Text.Contains(Method, "manual") or
                    Text.Contains(Method, "mechanical") or
                    Text.Contains(Method, "excavat") or
                    Text.Contains(Method, "physical removal") or
                    Text.Contains(Method, "mopping") or
                    Text.Contains(Method, "skimming") or
                    Text.Contains(Method, "shoreline cleanup") or
                    Text.Contains(Method, "flushing") or
                    Text.Contains(Method, "washing"),

                IsChemical =
                    Text.Contains(Method, "chemical") or
                    Text.Contains(Method, "bio-enzyme"),

                IsNutrients =
                    Text.Contains(Method, "nutrient") or
                    Text.Contains(Method, "npk"),

                IsThermal =
                    Text.Contains(Method, "thermal"),

                IsImmobilization =
                    Text.Contains(Method, "immobil"),

                IsRecycling =
                    Text.Contains(Method, "recycl"),

                Detail =
                    if IsNotRecorded then "Not Recorded"
                    else if IsNotApplicable then "Not Applicable"
                    else if IsAABT then "Accelerated Aerobic Bioremediation (AABT)"
                    else if IsBiosparging then "Biosparging"
                    else if IsRENA then "RENA Method"
                    else if IsNatural then "Natural Attenuation / MNA"
                    else if IsBioremediation then "Bioremediation"
                    else if IsLandfarming then "Landfarming"
                    else if IsWindrowing then "Windrowing"
                    else if IsSoilTreatment then "Other Soil Treatment"
                    else if IsPhysical then "Manual / Mechanical / Physical Removal"
                    else if IsChemical then "Chemical / Bio-enzyme Treatment"
                    else if IsNutrients then "Nutrient Application"
                    else if IsThermal then "Thermal Treatment"
                    else if IsImmobilization then "Immobilization"
                    else if IsRecycling then "Recycling"
                    else if Text.Contains(Method, "aesthetic") then "Scope / Objective Description"
                    else "Other / Unclassified"
            in
                Detail,
        type text
    )
```

## 68_combined_method_indicator.txt

```powerquery
= Table.AddColumn(
        #"Added Custom1",
        "combined_method_indicator",
        each
            let
                RawValue = try [remediation_clean] otherwise null,

                Description =
                    if RawValue = null then
                        ""
                    else
                        Text.Lower(Text.Trim(Text.From(RawValue))),

                IsNotRecorded =
                    Description = "" or
                    Description = "null" or
                    Description = "none",

                IsNotApplicable =
                    Description = "na" or
                    Description = "n/a" or
                    Text.Contains(Description, "not applicable") or
                    Text.Contains(Description, "no need for remediation"),

                HasAttenuation =
                    Text.Contains(Description, "rena") or
                    Text.Contains(Description, "natural attenuation") or
                    Text.Contains(Description, "mna"),

                HasBiologicalTreatment =
                    Text.Contains(Description, "bioremediation") or
                    Text.Contains(Description, "bio-remediation") or
                    Text.Contains(Description, "bio remediation") or
                    Text.Contains(Description, "bio_remediation") or
                    Text.Contains(Description, "biological") or
                    Text.Contains(Description, "biodegradation") or
                    Text.Contains(Description, "aabt") or
                    Text.Contains(Description, "accelerated aerobic"),

                HasBiosparging =
                    Text.Contains(Description, "biosparging"),

                HasManual =
                    Text.Contains(Description, "manual"),

                HasMechanical =
                    Text.Contains(Description, "mechanical"),

                HasClearing =
                    Text.Contains(Description, "clear"),

                HasExcavation =
                    Text.Contains(Description, "excavat"),

                HasLandfarming =
                    Text.Contains(Description, "landfarm") or
                    Text.Contains(Description, "land farm"),

                HasWindrowing =
                    Text.Contains(Description, "windrow") or
                    Text.Contains(Description, "widrow") or
                    Text.Contains(Description, "windra"),

                HasTilling =
                    Text.Contains(Description, "till"),

                HasHomogenization =
                    Text.Contains(Description, "homogen"),

                HasAeration =
                    Text.Contains(Description, "aerat"),

                HasMopping =
                    Text.Contains(Description, "mopp"),

                HasSkimming =
                    Text.Contains(Description, "skimm"),

                HasPhysicalRemoval =
                    Text.Contains(Description, "physical removal") or
                    Text.Contains(Description, "shoreline cleanup"),

                HasWashing =
                    Text.Contains(Description, "washing") or
                    Text.Contains(Description, "flushing"),

                HasChemicalTreatment =
                    Text.Contains(Description, "chemical"),

                HasBioEnzyme =
                    Text.Contains(Description, "bio-enzyme") or
                    Text.Contains(Description, "bio enzyme") or
                    Text.Contains(Description, "bioenzyme"),

                HasNutrientApplication =
                    Text.Contains(Description, "nutrient") or
                    Text.Contains(Description, "npk") or
                    Text.Contains(Description, "fertilizer"),

                HasThermalTreatment =
                    Text.Contains(Description, "thermal"),

                HasImmobilization =
                    Text.Contains(Description, "immobil"),

                HasRecycling =
                    Text.Contains(Description, "recycl"),

                HasBulking =
                    Text.Contains(Description, "bulking"),

                HasLandfilling =
                    Text.Contains(Description, "land filling") or
                    Text.Contains(Description, "landfilling"),

                MethodFlags = {
                    HasAttenuation,
                    HasBiologicalTreatment,
                    HasBiosparging,
                    HasManual,
                    HasMechanical,
                    HasClearing,
                    HasExcavation,
                    HasLandfarming,
                    HasWindrowing,
                    HasTilling,
                    HasHomogenization,
                    HasAeration,
                    HasMopping,
                    HasSkimming,
                    HasPhysicalRemoval,
                    HasWashing,
                    HasChemicalTreatment,
                    HasBioEnzyme,
                    HasNutrientApplication,
                    HasThermalTreatment,
                    HasImmobilization,
                    HasRecycling,
                    HasBulking,
                    HasLandfilling
                },

                MethodCount =
                    List.Count(
                        List.Select(MethodFlags, each _ = true)
                    )
            in
                if IsNotRecorded then "Not Recorded"
                else if IsNotApplicable then "Not Applicable"
                else if MethodCount >= 2 then "Yes"
                else "No",
        type text
    )
```

## 69_facility_type_norrmalized.txt

```powerquery
= Table.AddColumn(
        #"Added Custom2",
        "facility_type_normalised",
        each
            if [typeoffacility] = null then
                null
            else
                Text.Upper(
                    Text.Trim(
                        Text.Clean(
                            Text.From([typeoffacility])
                        )
                    )
                )
    )
```

## 70_facility_type_clean.txt

```powerquery
= Table.AddColumn(
        #"Added Custom3",
        "facility_type_clean",
        each
            let
                Facility = [facility_type_normalised],

                Result =
                    if Facility = null or Facility = "" then "Not Recorded"

                    else if List.Contains(
                        {"GAS LINE", "GASLINE"},
                        Facility
                    ) then "Gas Line"

                    else if List.Contains(
                        {"EXPORT LINE", "EXPORTLINE", "EXPORT PIPELINE", "EXPOT LINE"},
                        Facility
                    ) then "Export Line"

                    else if List.Contains(
                        {"DELIVERY LINE", "DELIVERYLINE", "DELIVERYLIMNE", "DELIVEY LINE", "DELIVER LINE"},
                        Facility
                    ) then "Delivery Line"

                    else if List.Contains(
                        {"TRUNK LINE", "TRUNKLINE", "TRUNLINE", "TRUNKLIE", "TTUNK LINE"},
                        Facility
                    ) then "Trunk Line"

                    else if List.Contains(
                        {"FLOW LINE", "FLOWLINE"},
                        Facility
                    ) then "Flow Line"

                    else if List.Contains(
                        {"BULK LINE", "BULKLINE", "BULKINE"},
                        Facility
                    ) then "Bulk Line"

                    else if List.Contains(
                        {"WELL HEAD", "WELLHEAD"},
                        Facility
                    ) then "Wellhead"

                    else if Facility = "FLARE AREA" then "Flare Area"

                    else if List.Contains(
                        {"BARGE", "ENVIRONMENTAL BARGE"},
                        Facility
                    ) then "Barge"

                    else if Facility = "TUG BOAT" then "Tug Boat"

                    else if List.Contains(
                        {"SINGLE POINT MOORING", "SPM", "SBM"},
                        Facility
                    ) then "Single Point Mooring"

                    else if Facility = "LOADING POINT" then "Loading Point"

                    else if Facility = "PLATFORM JACKET" then "Platform Jacket"

                    else if Facility = "PLATFORM" then "Platform"

                    else if Facility = "FPSO" then "FPSO"

                    else if Facility = "OTHER" or Facility = "OTHER:" then "Other (Unspecified)"

                    else if Text.StartsWith(Facility, "OTHER:") then "Other (Specified)"

                    else Facility
            in
                Result
    )
```

## 71_facility_category.txt

```powerquery
= Table.AddColumn(#"Added Custom4", "facility_category", each let
    RawFacility = [facility_type_normalised],

    Facility =
        if RawFacility = null then
            ""
        else
            Text.Upper(Text.Trim(Text.From(RawFacility))),

    Description =
        if Text.StartsWith(Facility, "OTHER:") then
            Text.Trim(
                Text.Range(Facility, 6),
                {" ", "(", ")"}
            )
        else
            Facility,

    Category =
        if Description = "" then
            "Not Recorded"

        else if List.Contains(
            {"OTHER", "NOT APPLICABLE", "N/A", "NA"},
            Description
        ) then
            "Not Applicable / Unspecified"

        else if Text.Contains(Description, "ILLEGAL BUNKER")
            or Text.Contains(Description, "ILLEGAL REFIN")
            or Text.Contains(Description, "BUNKERY ACTIV")
            or Text.Contains(Description, "SUSPECTED ILLEGAL")
        then
            "Operational Activity / Incident Description"

        else if Text.Contains(Description, "OIL DEPOSITED")
            or Text.Contains(Description, "SURFACE WATER")
            or Text.Contains(Description, "OPEN SEA")
            or Text.Contains(Description, "SHORELINE")
            or Text.Contains(Description, "OILY WATER")
            or Text.Contains(Description, "EFFLUENT")
            or Text.Contains(Description, "WELL WATER")
        then
            "Environmental or Discharge Location"

        else if Text.Contains(Description, "FLARE")
            or Text.Contains(Description, "FLARELINE")
        then
            "Flare and Combustion Infrastructure"

        else if Text.Contains(Description, "PIPELINE")
            or Text.Contains(Description, "TRUNK LINE")
            or Text.Contains(Description, "TRUNKLINE")
            or Text.Contains(Description, "TRUNKLIE")
            or Text.Contains(Description, "TTUNK LINE")
            or Text.Contains(Description, "TRUNLINE")
            or Text.Contains(Description, "BULK LINE")
            or Text.Contains(Description, "BULKLINE")
            or Text.Contains(Description, "BULKINE")
            or Text.Contains(Description, "DELIVERY LINE")
            or Text.Contains(Description, "DELIVERYLINE")
            or Text.Contains(Description, "DELIVERY GAS LINE")
            or Text.Contains(Description, "EXPORT LINE")
            or Text.Contains(Description, "EXPORTLINE")
            or Text.Contains(Description, "EXPOT LINE")
            or Text.Contains(Description, "FLOWLINE")
            or Text.Contains(Description, "FLOW LINE")
            or Text.Contains(Description, "GAS LINE")
            or Text.Contains(Description, "GASLINE")
            or Text.Contains(Description, "GAS PIPELINE")
            or Text.Contains(Description, "GAS LIFT LINE")
            or Text.Contains(Description, "GAS LIGT LINE")
            or Text.Contains(Description, "GAS INJECTION LINE")
            or Text.Contains(Description, "RISER")
            or Text.Contains(Description, "DRAIN LINE")
            or Text.Contains(Description, "DISCHARGE LINE")
            or Text.Contains(Description, "HOSE")
            or Text.Contains(Description, "DRAIN HEADER")
            or Text.Contains(Description, "DRAINAGE PIPE")
            or Text.Contains(Description, "RECYCLE LINE")
        then
            "Pipeline and Flowline Infrastructure"

        else if Text.Contains(Description, "WELLHEAD")
            or Text.Contains(Description, "WELL HEAD")
            or Text.Contains(Description, "PLATFORM")
            or Text.Contains(Description, "FLOW STATION")
            or Text.Contains(Description, "FPSO")
            or Text.Contains(Description, "PROCESSING FACILITY")
            or Text.Contains(Description, "PROCESSING PLANT")
            or Text.Contains(Description, "GAS PLANT")
            or Text.Contains(Description, "TREATMENT PLANT")
            or Text.Contains(Description, "TREATMENT UNIT")
            or Text.Contains(Description, "REFINERY")
            or Text.Contains(Description, "TERMINAL")
            or Text.Contains(Description, "POWER PLANT")
            or Text.Contains(Description, "MUD PLANT")
            or Text.Contains(Description, "FILLING STATION")
            or Text.Contains(Description, "LACT UNIT")
            or Text.Contains(Description, "SEPARATOR")
            or Text.Contains(Description, "SCRUBBER")
            or Text.Contains(Description, "OXIDIZER COLUMN")
        then
            "Production and Processing Facilities"

        else if Text.Contains(Description, "TANK")
            or Text.Contains(Description, "SUMP")
            or Text.Contains(Description, "SAVER PIT")
            or Text.Contains(Description, "WASTE PIT")
            or Text.Contains(Description, "SKIMMER")
            or Text.Contains(Description, "SKIMMING PIT")
            or Text.Contains(Description, "SKIMMING BASIN")
            or Text.Contains(Description, "DRAINAGE")
            or Text.Contains(Description, "RETENTION POND")
            or Text.Contains(Description, "CATCHMENT BASIN")
            or Text.Contains(Description, "BUND WALL")
            or Text.Contains(Description, "BUNDWALL")
            or Text.Contains(Description, "BORROW-PIT")
            or Text.Contains(Description, "BORROW PIT")
            or Text.Contains(Description, "OPEN DRAIN")
            or Text.Contains(Description, "OIL TRAP")
            or Text.Contains(Description, "RELIEF DRUM")
        then
            "Storage and Drainage Infrastructure"

        else if Text.Contains(Description, "BARGE")
            or Text.Contains(Description, "VESSEL")
            or Text.Contains(Description, "BOAT")
            or Text.Contains(Description, "MOORING")
            or Text.Contains(Description, "LOADING BERTH")
            or Text.Contains(Description, "LOADING JETTY")
            or Text.Contains(Description, "LOADING POINT")
            or Text.Contains(Description, "BUOY")
            or Text.Contains(Description, "ROAD TANKER")
            or Text.Contains(Description, "TRI-CATENARY")
            or Text.Contains(Description, "SEA CHEST")
        then
            "Marine and Loading Infrastructure"

        else if Text.Contains(Description, "PUMP")
            or Text.Contains(Description, "MANIFOLD")
            or Text.Contains(Description, "VALVE")
            or Text.Contains(Description, "FLANGE")
            or Text.Contains(Description, "COMPRESSOR")
            or Text.Contains(Description, "METER")
            or Text.Contains(Description, "SKID")
            or Text.Contains(Description, "REGULATOR")
            or Text.Contains(Description, "INSTRUMENT")
            or Text.Contains(Description, "ACTUATOR")
            or Text.Contains(Description, "SEAL")
            or Text.Contains(Description, "HEADER")
            or Text.Contains(Description, "CONDUCTOR")
            or Text.Contains(Description, "JACKET")
            or Text.Contains(Description, "MAST")
            or Text.Contains(Description, "GENERATOR")
        then
            "Equipment and Mechanical Components"

        else
            "Unclassified / Requires Review"
in
    Category)
```

## 72_facility_classification_status.txt

```powerquery
= Table.AddColumn(
        #"Filtered Rows1",
        "facility_classification_status",
        each
            let
                Facility = [facility_type_normalised],
                Category = [facility_category],

                Abbreviations = {
                    "BL", "CP", "FD", "FL", "FP", "FS",
                    "GL", "MF", "PL", "PS", "RG", "ST",
                    "TF", "TK", "WH"
                },

                Result =
                    if Facility = null or Facility = "" then
                        "Not Recorded"

                    else if Category = "Other (Unspecified)" then
                        "Other - Unspecified"

                    else if Category = "Unknown or Unidentified" then
                        "Unknown or Unidentified"

                    else if List.Contains(Abbreviations, Facility) then
                        "Unclassified Abbreviation"

                    else if Text.StartsWith(Facility, "OTHER:") then
                        "Other - Specified Description"

                    else if Facility <> [facility_type_clean] then
                        "Standardised"

                    else
                        "Retained - Review"
            in
                Result
    )
```
