# DAX measure register

**Source:** supplied DAX export archive. **Measures found:** 56. Formulas below are reproduced from the supplied text files, not regenerated.

> Validation status: the project owner confirms that the exported DAX measures and formulas have been evaluated in Power BI Desktop. The 56 formulas below are reproduced from the supplied text exports. This register preserves the exported definitions; it is not a substitute for the live model or its evaluation context.

## Company Name Completeness (%)

**Source file:** `01_company_name_completeness(%).txt`

```DAX
Company Name Completeness (%) = 
DIVIDE(
    [Company Name Recorded Count],
    [Company Name Recorded Count] + [Company Name Unavailable Count],
    0
)
```

## Company Name Missing Count

**Source file:** `02_company_name_missing_count.txt`

```DAX
Company Name Missing Count = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    ISBLANK('oil_spill incidents_for_analysis'[company_clean])
)
```

## Company Name Recorded Count

**Source file:** `03_company_name_recorded_count.txt`

```DAX
Company Name Recorded Count = 
COUNTROWS('oil_spill incidents_for_analysis')
    - [Company Name Unavailable Count]
```

## Company Name Unavailable Count

**Source file:** `04_company_name_unavailable_count.txt`

```DAX
Company Name Unavailable Count = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        'oil_spill incidents_for_analysis',
        VAR CompanyName =
            LOWER(
                TRIM(
                    COALESCE(
                        'oil_spill incidents_for_analysis'[company_clean],
                        ""
                    )
                )
            )
        RETURN
            CompanyName = ""
                || CompanyName IN {
                    "not recorded",
                    "unknown",
                    "null",
                    "none"
                }
    )
)
```

## Confirmed Geolocated Incident Trend Label

**Source file:** `06_confirmed_geolocated_incident_trend_label.txt`

```DAX
Confirmed Geolocated Incident Trend Label = 
VAR ChangeValue = [Confirmed Geolocated Incident Change %]
RETURN
IF(
    ISBLANK(ChangeValue),
    BLANK(),
    SWITCH(
        TRUE(),
        ChangeValue > 0, "▲ ",
        ChangeValue < 0, "▼ ",
        ""
    ) & FORMAT(ABS(ChangeValue), "0.0%")
)
```

## Confirmed Geolocated Incidents

**Source file:** `07_confirmed_geolocated_incidents.txt`

```DAX
Confirmed Geolocated Incidents = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    'oil_spill incidents_for_analysis'[Status] = "Confirmed",
    FILTER(
        'oil_spill incidents_for_analysis',
        NOT(ISBLANK('oil_spill incidents_for_analysis'[Latitude])) &&
        NOT(ISBLANK('oil_spill incidents_for_analysis'[Longitude]))
    )
)
```

## Date Sequence Consistency (%)

**Source file:** `08_date_sequence_consistency(%).txt`

```DAX
Date Sequence Consistency (%) = 
DIVIDE(
    [Records with Both Dates] - [Invalid Date Sequence Count],
    [Records with Both Dates],
    0
)
```

## Estimated Quantity Category Count

**Source file:** `09_estimated_quantity_category_count.txt`

```DAX
Estimated Quantity Category Count = 
SWITCH(
    SELECTEDVALUE('Estimated Quantity Categories'[Category]),
    "Positive Quantity", [Positive Estimated Quantity],
    "Zero Quantity", [Zero Estimated Quantity],
    "Blank", [Missing Estimated Quantity],
    "Other / Requires Review", [Unclassified Estimated Quantity],
    BLANK()
)
```

## Geographic Coverage %

**Source file:** `10_geographic_coverage(%).txt`

```DAX
Geographic Coverage % = 
DIVIDE(
    [Total Geolocated Incidents],
    [Total Incident],
    0
)
```

## Geolocated Incident Change %

**Source file:** `11_geolacated_incident_change(%).txt`

```DAX
Geolocated Incident Change % = 
VAR PriorYear = [Previous Year Geolocated Incidents]
RETURN
IF(
    ISBLANK(PriorYear) || PriorYear = 0,
    BLANK(),
    DIVIDE(
        [Total Geolocated Incidents] - PriorYear,
        PriorYear
    )
)
```

## Geolocated Incident Trend Label

**Source file:** `12_geolacted_incident_trend_label.txt`

```DAX
Geolocated Incident Trend Label = 
VAR ChangeValue = [Geolocated Incident Change %]
RETURN
IF(
    ISBLANK(ChangeValue),
    BLANK(),
    SWITCH(
        TRUE(),
        ChangeValue > 0, "▲ ",
        ChangeValue < 0, "▼ ",
        ""
    ) & FORMAT(ABS(ChangeValue), "0.0%")
)
```

## Incident Date Completeness (%)

**Source file:** `13_incident_date_completeness(%).txt`

```DAX
Incident Date Completeness (%) = 
DIVIDE(
    [Incident Date Recorded Count],
    [Incident Date Recorded Count] + [Incident Date Missing Count],
    0
)
```

## Incident Date Missing Count

**Source file:** `14_incident_date_missing_count.txt`

```DAX
Incident Date Missing Count = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    ISBLANK('oil_spill incidents_for_analysis'[incidentdate])
)
```

## Incident Date Recorded Count

**Source file:** `15_incident_date_recorded_count.txt`

```DAX
Incident Date Recorded Count = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    NOT(
        ISBLANK('oil_spill incidents_for_analysis'[incidentdate])
    )
)
```

## Incidents with Final Laboratory Result Date

**Source file:** `16_incident_with_final_laboratory_result_date.txt`

```DAX
Incidents with Final Laboratory Result Date = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        'oil_spill incidents_for_analysis',
        NOT(
            ISBLANK(
                'oil_spill incidents_for_analysis'[finallabresultsdate]
            )
        )
    )
)
```

## Incidents with Recorded Cleanup Completion

**Source file:** `17_incidents_with_recorded_cleanup_completion.txt`

```DAX
Incidents with Recorded Cleanup Completion = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        'oil_spill incidents_for_analysis',
        NOT(
            ISBLANK(
                'oil_spill incidents_for_analysis'[cleanupcompleteddate]
            )
        )
    )
)
```

## Incidents with Recorded Containment

**Source file:** `18_incidents_with_recorded_containment.txt`

```DAX
Incidents with Recorded Containment = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        'oil_spill incidents_for_analysis',
        NOT(
            ISBLANK(
                'oil_spill incidents_for_analysis'[containment_clean]
            )
        )
        &&
        TRIM(
            'oil_spill incidents_for_analysis'[containment_clean]
        ) <> ""
    )
)
```

## Incidents with Recorded Post-Cleanup Inspection

**Source file:** `19_incidentss_with_recorded_post_cleanup_inspection.txt`

```DAX
Incidents with Recorded Post-Cleanup Inspection = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        'oil_spill incidents_for_analysis',
        NOT(
            ISBLANK(
                'oil_spill incidents_for_analysis'[postcleanupinspectiondate]
            )
        )
    )
)
```

## Incidents with Recorded Remediation Start

**Source file:** `20_incidents_wih_recorded_remediation_start.txt`

```DAX
Incidents with Recorded Remediation Start = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        'oil_spill incidents_for_analysis',
        NOT(
            ISBLANK(
                'oil_spill incidents_for_analysis'[remediationstart]
            )
        )
    )
)
```

## Invalid Date Sequence Count

**Source file:** `21_invalid_date_sequence_count.txt`

```DAX
Invalid Date Sequence Count = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        'oil_spill incidents_for_analysis',
        NOT(ISBLANK('oil_spill incidents_for_analysis'[incidentdate]))
            &&
        NOT(ISBLANK('oil_spill incidents_for_analysis'[reportdate]))
            &&
        'oil_spill incidents_for_analysis'[reportdate]
            < 'oil_spill incidents_for_analysis'[incidentdate]
    )
)
```

## Latitude Record t

**Source file:** `22_latitude_record_t.txt`

```DAX
Latitude Record t = 
VAR SelectedCategory =
    SELECTEDVALUE(
        'Coordinate Status'[Status Category]
    )
RETURN
    CALCULATE(
        COUNT('oil_spill incidents_for_analysis'[id]),
        KEEPFILTERS(
            'oil_spill incidents_for_analysis'[latitude_status]
                = SelectedCategory
        )
    )
```

## LGA Information Completeness (%)

**Source file:** `23_Lga_information_completeness(%).txt`

```DAX
LGA Information Completeness (%) = 
DIVIDE(
    [LGA Recorded Count],
    [LGA Recorded Count] + [LGA Unavailable Count],
    0
)
```

## LGA Missing Count

**Source file:** `24_lga_missing_count.txt`

```DAX
LGA Missing Count = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    ISBLANK('oil_spill incidents_for_analysis'[lga_standard])
)
```

## LGA Recorded Count

**Source file:** `25_lga_recorded_count.txt`

```DAX
LGA Recorded Count = 
COUNTROWS('oil_spill incidents_for_analysis')
    - [LGA Unavailable Count]
```

## LGA Unavailable Count

**Source file:** `26_lga_unvailable_count.txt`

```DAX
LGA Unavailable Count = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        'oil_spill incidents_for_analysis',
        VAR LGAName =
            LOWER(
                TRIM(
                    COALESCE(
                        'oil_spill incidents_for_analysis'[lga_standard],
                        ""
                    )
                )
            )
        RETURN
            LGAName = ""
                || LGAName IN {
                    "not recorded",
                    "unknown",
                    "null",
                    "none"
                }
    )
)
```

## LGAs Affected

**Source file:** `27_lgas_affected.txt`

```DAX
LGAs Affected = 
CALCULATE(
    DISTINCTCOUNT('oil_spill incidents_for_analysis'[lga]),
    'oil_spill incidents_for_analysis'[lga] <> BLANK()
)
```

## Missing Estimated Quantity

**Source file:** `28_missing_estimated_quantity.txt`

```DAX
Missing Estimated Quantity = 
COUNTROWS(
    FILTER(
        'oil_spill incidents_for_analysis',
        ISBLANK('oil_spill incidents_for_analysis'[estimatedquantity])
            || TRIM('oil_spill incidents_for_analysis'[estimatedquantity]) = ""
    )
)
```

## Positive Estimated Quantity

**Source file:** `29_positive_estimated_quantity.txt`

```DAX
Positive Estimated Quantity = 
COUNTROWS(
    FILTER(
        'oil_spill incidents_for_analysis',
        IFERROR(
            VALUE('oil_spill incidents_for_analysis'[estimatedquantity]),
            0
        ) > 0
    )
)
```

## Previous Year Confirmed Geolocated Incidents

**Source file:** `30_previous_year_confirmed_geolocated_incidents.txt`

```DAX
Previous Year Confirmed Geolocated Incidents = 
CALCULATE(
    [Confirmed Geolocated Incidents],
    SAMEPERIODLASTYEAR(Calender[Date])
)
```

## Previous Year Geolocated Incidents

**Source file:** `31_previous_year_geolocated_incidents.txt`

```DAX
Previous Year Geolocated Incidents = 
CALCULATE(
    [Total Geolocated Incidents],
    SAMEPERIODLASTYEAR(Calender[Date])
)
```

## Records with Both Dates

**Source file:** `32_records_with_both_dates.txt`

```DAX
Records with Both Dates = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        'oil_spill incidents_for_analysis',
        NOT(ISBLANK('oil_spill incidents_for_analysis'[incidentdate]))
            &&
        NOT(ISBLANK('oil_spill incidents_for_analysis'[reportdate]))
    )
)
```

## State Information Completeness (%)

**Source file:** `33_state_information_completeness(%).txt`

```DAX
State Information Completeness (%) = 
DIVIDE(
    [State Recorded Count],
    [State Recorded Count] + [State Unavailable Count],
    0
)
```

## State Missing Count

**Source file:** `34_state_missing_count.txt`

```DAX
State Missing Count = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    ISBLANK('oil_spill incidents_for_analysis'[states_clean])
)
```

## State Recorded Count

**Source file:** `35_state_recorded_count.txt`

```DAX
State Recorded Count = 
COUNTROWS('oil_spill incidents_for_analysis')
    - [State Unavailable Count]
```

## State Unavailable Count

**Source file:** `36_state_unavailable_count.txt`

```DAX
State Unavailable Count = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        'oil_spill incidents_for_analysis',
        VAR StateName =
            LOWER(
                TRIM(
                    COALESCE(
                        'oil_spill incidents_for_analysis'[states_clean],
                        ""
                    )
                )
            )
        RETURN
            StateName = ""
                || StateName IN {
                    "not recorded",
                    "unknown",
                    "null",
                    "none"
                }
    )
)
```

## States Affected

**Source file:** `37_states_affected.txt`

```DAX
States Affected = 
CALCULATE(
    DISTINCTCOUNT('oil_spill incidents_for_analysis'[states_clean]),
    'oil_spill incidents_for_analysis'[states_clean] <> BLANK()
)
```

## Test Latitude Blank

**Source file:** `38_test_latutude_blank.txt`

```DAX
Test Latitude Blank = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        ALL('oil_spill incidents_for_analysis'),
        ISBLANK('oil_spill incidents_for_analysis'[latitude_status])
    )
)
```

## Total Geolocated Incidents

**Source file:** `39_total_geolocated_incidents.txt`

```DAX
Total Geolocated Incidents = 
CALCULATE(
    COUNTROWS('oil_spill incidents_for_analysis'),
    FILTER(
        'oil_spill incidents_for_analysis',
        NOT(ISBLANK('oil_spill incidents_for_analysis'[Latitude])) &&
        NOT(ISBLANK('oil_spill incidents_for_analysis'[Longitude]))
    )
)
```

## Unclassified Estimated Quantity

**Source file:** `40_unclassified_estimated_quantity.txt`

```DAX
Unclassified Estimated Quantity = 
COUNTROWS('oil_spill incidents_for_analysis')
    - [Positive Estimated Quantity]
    - [Zero Estimated Quantity]
    - [Missing Estimated Quantity]
```

## Zero Estimated Quantity

**Source file:** `41_zero_estimated_quantity.txt`

```DAX
Zero Estimated Quantity = 
COUNTROWS(
    FILTER(
        'oil_spill incidents_for_analysis',
        VAR Qty =
            IFERROR(
                VALUE('oil_spill incidents_for_analysis'[estimatedquantity]),
                BLANK()
            )
        RETURN
            NOT ISBLANK(Qty) && Qty = 0
    )
)
```

## Average Incidents per Company

**Source file:** `42_average_incidents_per_company.txt`

```DAX
Average Incidents per Company = 
DIVIDE(
    [Total Incident],
    [Total Reporting Companies],
    0
)
```

## Companies with Multiple Incidents

**Source file:** `43_companies_with_multiple_incidents.txt`

```DAX
Companies with Multiple Incidents = 
COUNTROWS(
    FILTER(
        VALUES('oil_spill incidents_for_analysis'[company_clean]),
        NOT ISBLANK('oil_spill incidents_for_analysis'[company_clean]) &&
        CALCULATE([Total Incident]) > 1
    )
)
```

## Confirmed Incident Change %

**Source file:** `44_confirmed_incident_change(%).txt`

```DAX
Confirmed Incident Change % = 
VAR PriorYear = [Previous Year Confirmed Incients]
RETURN
IF(
    ISBLANK(PriorYear) || PriorYear = 0,
    BLANK(),
    DIVIDE(
        [Confirmed Incidents] - PriorYear,
        PriorYear
    )
)
```

## Confirmed Incident Trend Label

**Source file:** `45_confirmed_incident_trend_label.txt`

```DAX
Confirmed Incident Trend Label = 
VAR ChangeValue = [Confirmed Incident Change %]
RETURN
IF(
    ISBLANK(ChangeValue),
    BLANK(),
    SWITCH(
        TRUE(),
        ChangeValue > 0, "▲ ",
        ChangeValue < 0, "▼ ",
        ""
    ) & FORMAT(ABS(ChangeValue), "0.0%")
)
```

## Confirmed Incidents

**Source file:** `46_confirmed_incidents.txt`

```DAX
Confirmed Incidents = CALCULATE(COUNTROWS('oil_spill incidents_for_analysis'),'oil_spill incidents_for_analysis'[Status] = "Confirmed")
```

## Confirmed Record Share

**Source file:** `47_confirmed_record_share.txt`

```DAX
Confirmed Record Share = DIVIDE([Confirmed Incidents],[Total Incident],0)
```

## Incident Change %

**Source file:** `48_incident_change(%).txt`

```DAX
Incident Change % = 
VAR PriorYear = [Previous Year Incidents]
RETURN
IF(
    ISBLANK(PriorYear) || PriorYear = 0,
    BLANK(),
    DIVIDE(
        [Total Incident] - PriorYear,
        PriorYear
    )
)
```

## Incident Trend Label

**Source file:** `50_incident_trend_label.txt`

```DAX
Incident Trend Label = 
VAR ChangeValue = [Incident Change %]
RETURN
IF(
    ISBLANK(ChangeValue),
    BLANK(),
    SWITCH(
        TRUE(),
        ChangeValue > 0, "▲ ",
        ChangeValue < 0, "▼ ",
        ""
    ) & FORMAT(ABS(ChangeValue), "0.0%")
)
```

## Previous Year Confirmed Incients

**Source file:** `51_previous_year_confirmed_incidents.txt`

```DAX
Previous Year Confirmed Incients = CALCULATE([Confirmed Incidents],SAMEPERIODLASTYEAR(Calender[Date]))
```

## Previous Year Incidents

**Source file:** `52_previous_year_incidents.txt`

```DAX
Previous Year Incidents = CALCULATE([Total Incident],SAMEPERIODLASTYEAR(Calender[Date]))
```

## Previous Year Reviewed Incidents

**Source file:** `53_previous_year_reviewed_incidents.txt`

```DAX
Previous Year Reviewed Incidents = 
CALCULATE(
    [Reviewed Incidents],
    SAMEPERIODLASTYEAR(Calender[Date])
)
```

## Reviewed Incident Change %

**Source file:** `54_reviewed_incident_change(%).txt`

```DAX
Reviewed Incident Change % = 
VAR PriorYear = [Previous Year Reviewed Incidents]
RETURN
IF(
    ISBLANK(PriorYear) || PriorYear = 0,
    BLANK(),
    DIVIDE(
        [Reviewed Incidents] - PriorYear,
        PriorYear
    )
)
```

## Reviewed Incident Trend Label

**Source file:** `55_reviewed_incident_trend_label.txt`

```DAX
Reviewed Incident Trend Label = 
VAR ChangeValue = [Reviewed Incident Change %]
RETURN
IF(
    ISBLANK(ChangeValue),
    BLANK(),
    SWITCH(
        TRUE(),
        ChangeValue > 0, "▲ ",
        ChangeValue < 0, "▼ ",
        ""
    ) & FORMAT(ABS(ChangeValue), "0.0%")
)
```

## Reviewed Incidents

**Source file:** `56_reviewed_incidents.txt`

```DAX
Reviewed Incidents = CALCULATE(COUNTROWS('oil_spill incidents_for_analysis'),'oil_spill incidents_for_analysis'[Status] ="Reviwed")
```

## Total Incident

**Source file:** `57_total_incidents.txt`

```DAX
Total Incident = COUNTROWS('oil_spill incidents_for_analysis')
```

## Total Reporting Companies

**Source file:** `58_total_reporting_companies.txt`

```DAX
Total Reporting Companies = 
CALCULATE(
    DISTINCTCOUNT('oil_spill incidents_for_analysis'[company_clean]),
    FILTER(
        'oil_spill incidents_for_analysis',
        NOT ISBLANK('oil_spill incidents_for_analysis'[company_clean]) &&
        TRIM('oil_spill incidents_for_analysis'[company_clean]) <> "" &&
        NOT (
            LOWER(TRIM('oil_spill incidents_for_analysis'[company_clean]))
            IN {"not recorded", "unknown", "null", "none"}
        )
    )
)
```
