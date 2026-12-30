# Power BI visual documentation

**Source:** report-definition package supplied by the user. Visual types and field references below were parsed from the report JSON. A visual title is included only where it was explicitly stored in the visual definition. Some visuals have no stored title, so they are identified by type and fields.

## Home

Visual containers found: **15**.

### Visual 1: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 2: TOTAL INCIDENT RECORDS
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.Total Incident`
  - `oil_spill incidents_for_analysis.Incident Change %`

### Visual 3: CONFIRMED INCIDENT SHARE
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.Confirmed Record Share`

### Visual 4: REVIEWED INCIDENTS
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.status`

### Visual 5: actionButton
- **Visual type:** `actionButton`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 6: actionButton
- **Visual type:** `actionButton`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 7: actionButton
- **Visual type:** `actionButton`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 8: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 9: actionButton
- **Visual type:** `actionButton`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 10: actionButton
- **Visual type:** `actionButton`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 11: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 12: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 13: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 14: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 15: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

## Executive Overview

Visual containers found: **20**.

### Visual 1: Company
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.company_clean`

### Visual 2: Recorded Incidents by Contaminant
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.contaminant`
  - `oil_spill incidents_for_analysis.Total Incident`

### Visual 3: Annual Distribution of Recorded Oil Spill Incidents
- **Visual type:** `lineChart`
- **Fields / measure references:**
  - `Calender.Year`
  - `oil_spill incidents_for_analysis.Total Incident`

### Visual 4: Distribution of Recorded Incidents by Status
- **Visual type:** `donutChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.status`
  - `oil_spill incidents_for_analysis.Total Incident`

### Visual 5: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 6: CONFIRMED INCIDENTS
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.Confirmed Incidents`
  - `oil_spill incidents_for_analysis.Confirmed Incident Change %`

### Visual 7: TOTAL INCIDENT RECORDS
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.Total Incident`
  - `oil_spill incidents_for_analysis.Incident Change %`

### Visual 8: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 9: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 10: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 11: Year
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `Calender.Year`

### Visual 12: REVIEWED INCIDENTS
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.status`

### Visual 13: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 14: CONFIRMED INCIDENT SHARE
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.Confirmed Record Share`

### Visual 15: Top 10 States by Recorded Oil Spill Incidents
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.states_clean`
  - `oil_spill incidents_for_analysis.Total Incident`

### Visual 16: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 17: Incident Status
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.status`

### Visual 18: State
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.states_clean`

### Visual 19: Top 10 Companies by Recorded Oil Spill Incidents
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.company_clean`
  - `oil_spill incidents_for_analysis.Total Incident`

### Visual 20: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

## Geographic Incident Analysis

Visual containers found: **22**.

### Visual 1: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 2: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.status`

### Visual 3: States
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.states_clean`

### Visual 4: Geographic Distribtion of Recorded Oil Spill Incidents
- **Visual type:** `iconMapProE938B1CED4834168A55864E1F8E7242E`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.longitude`
  - `oil_spill incidents_for_analysis.latitude`
  - `oil_spill incidents_for_analysis.id`
  - `oil_spill incidents_for_analysis.Total Incident`
  - `oil_spill incidents_for_analysis.states_clean`
  - `oil_spill incidents_for_analysis.company`
  - `oil_spill incidents_for_analysis.status`
  - `oil_spill incidents_for_analysis.lga`

### Visual 5: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.States Affected`

### Visual 6: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.Geographic Coverage %`

### Visual 7: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.Total Geolocated Incidents`

### Visual 8: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 9: GEOGRAPHIC INCIDENT ANALYSIS
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 10: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 11: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 12: Year
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `Calender.Year`

### Visual 13: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.LGAs Affected`

### Visual 14: Top 10 States by Confirmed Oil Spill Incidents
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.states_clean`
  - `oil_spill incidents_for_analysis.Confirmed Incidents`

### Visual 15: Reviewed Oil Spill Incidents by Year
- **Visual type:** `lineChart`
- **Fields / measure references:**
  - `Calender.Year`
  - `oil_spill incidents_for_analysis.id`

### Visual 16: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.Confirmed Geolocated Incidents`

### Visual 17: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.lga`

### Visual 18: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.lga`

### Visual 19: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 20: Confirmed Oil Spill Incidents by Year
- **Visual type:** `lineChart`
- **Fields / measure references:**
  - `Calender.Year`
  - `oil_spill incidents_for_analysis.id`

### Visual 21: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 22: Top 10 LGAs by Recorded Oil Spill Incidents
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.lga`
  - `oil_spill incidents_for_analysis.Total Incident`

## Environmental Response & Remediation

Visual containers found: **22**.

### Visual 1: Recorded Remediation Activities by Year
- **Visual type:** `clusteredColumnChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.remediationstart`
  - `Calender.Incidents with Recorded Remediation Start`

### Visual 2: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.lga`

### Visual 3: Distribution of Recorded Remediation Methods and Techniques
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.remediation_method_detail`
  - `oil_spill incidents_for_analysis.Total Incident`

### Visual 4: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.Incidents with Final Laboratory Result Date`

### Visual 5: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.Incidents with Recorded Cleanup Completion`

### Visual 6: Distribution of Recorded Containment Status
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.containment_status`
  - `oil_spill incidents_for_analysis.Total Incident`

### Visual 7: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.states_clean`

### Visual 8: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.remediation_method_detail`

### Visual 9: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.Incidents with Recorded Containment`

### Visual 10: Recorded Final Laboratory Result Dates by Year
- **Visual type:** `clusteredColumnChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.finallabresultsdate`
  - `Calender.Incidents with Final Laboratory Result Date`

### Visual 11: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 12: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 13: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 14: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.Incidents with Recorded Remediation Start`

### Visual 15: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.Incidents with Recorded Post-Cleanup Inspection`

### Visual 16: Recorded Post-Cleanup Inspection by Year
- **Visual type:** `clusteredColumnChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.postcleanupinspectiondate`
  - `Calender.Incidents with Recorded Post-Cleanup Inspection`

### Visual 17: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 18: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `Calender.Year`

### Visual 19: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.remediation_category`

### Visual 20: Recorded Cleanup Completions by Year
- **Visual type:** `clusteredColumnChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.cleanupcompleteddate`
  - `Calender.Incidents with Recorded Cleanup Completion`

### Visual 21: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 22: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

## Company Reporting and Operational Pattern

Visual containers found: **22**.

### Visual 1: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.Average Incidents per Company`

### Visual 2: Incident Distribution by Broad Facility Category 
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.facility_category`
  - `oil_spill incidents_for_analysis.Total Incident`

### Visual 3: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.cause_label`

### Visual 4: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.lga`

### Visual 5: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 6: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `Calender.Year`

### Visual 7: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 8: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.Companies with Multiple Incidents`

### Visual 9: TOTAL REPORTING COMPANIES
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.company_clean`

### Visual 10: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 11: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.company`

### Visual 12: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.Total Incident`

### Visual 13: Median Incident Reporting Delay by Company
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.company_clean`
  - `oil_spill incidents_for_analysis.Median Reporting Delay (Days)`

### Visual 14: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 15: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 16: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.states_clean`

### Visual 17: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 18: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.facility_category`

### Visual 19: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 20: Company Incident Distribution by Reported Cause
- **Visual type:** `barChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.company_clean`
  - `oil_spill incidents_for_analysis.cause_label`
  - `oil_spill incidents_for_analysis.Total Incident`

### Visual 21: Company Reporting Coverage Across States
- **Visual type:** `pivotTable`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.states_clean`
  - `oil_spill incidents_for_analysis.company_clean`
  - `oil_spill incidents_for_analysis.Total Incident`

### Visual 22: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

## Environmental and Data Quality

Visual containers found: **19**.

### Visual 1: textbox
- **Visual type:** `textbox`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 2: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 3: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 4: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 5: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 6: shape
- **Visual type:** `shape`
- **Fields / measure references:** No field projection was exposed in the parsed query definition (may be a shape, text, image, button, or other non-data visual).

### Visual 7: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.Company Name Completeness (%)`

### Visual 8: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.Date Sequence Consistency (%)`

### Visual 9: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.Incident Date Completeness (%)`

### Visual 10: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.State Information Completeness (%)`

### Visual 11: cardVisual
- **Visual type:** `cardVisual`
- **Fields / measure references:**
  - `Calender.LGA Information Completeness (%)`

### Visual 12: Habitat Information Classification & Verification Status
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.habitat_status`
  - `oil_spill incidents_for_analysis.id`

### Visual 13: Top Recorded Spill-Affected Habitat Classification
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.habitat_label`
  - `oil_spill incidents_for_analysis.id`

### Visual 14: Estimated Spill Quantity Reporting Status
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.estimatedquantity_status`
  - `oil_spill incidents_for_analysis.id`

### Visual 15: Coordinate Validation Status
- **Visual type:** `donutChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.coord_ok`
  - `oil_spill incidents_for_analysis.id`

### Visual 16: Recovered Quantity Reporting Status
- **Visual type:** `clusteredBarChart`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.quantityrecovered_status`
  - `oil_spill incidents_for_analysis.id`

### Visual 17: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `Calender.Year`

### Visual 18: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.states_clean`

### Visual 19: slicer
- **Visual type:** `slicer`
- **Fields / measure references:**
  - `oil_spill incidents_for_analysis.lga`
