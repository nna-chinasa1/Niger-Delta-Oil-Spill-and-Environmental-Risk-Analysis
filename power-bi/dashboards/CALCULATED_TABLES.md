# Calculated tables and supporting Power Query expressions

This register separates table definitions and M expressions from DAX measures. The supplied export includes both DAX calculated-table expressions and Power Query M snippets. File names are preserved.

## 62_coordinate_status.txt

```DAX
Coordinate Status = 
VAR StatusCategories =
    DATATABLE(
        "Status Category", STRING,
        {
            {"Blank"},
            {"Converted: inside Nigeria range"},
            {"Empty: NaN placeholder"},
            {"Empty: unreadable text"},
            {"Empty: zero"},
            {"Review: outside Nigeria range"},
            {"Valid: inside Nigeria range"}
        }
    )

RETURN
    ADDCOLUMNS(
        StatusCategories,

        "Latitude Record Count",
            VAR CategoryName = [Status Category]
            RETURN
                CALCULATE(
                    COUNTROWS('oil_spill incidents_for_analysis'),
                    REMOVEFILTERS('oil_spill incidents_for_analysis'[latitude_status]),
                    'oil_spill incidents_for_analysis'[latitude_status] = CategoryName
                ),

        "Longitude Record Count",
            VAR CategoryName = [Status Category]
            RETURN
                CALCULATE(
                    COUNTROWS('oil_spill incidents_for_analysis'),
                    REMOVEFILTERS('oil_spill incidents_for_analysis'[longitude_status]),
                    'oil_spill incidents_for_analysis'[longitude_status] = CategoryName
                )
    )
```

## 63_coordinate_status_categories.txt

```DAX
Coordinate Status Categories = 
DATATABLE(
    "Status Category", STRING,
    {
        {"Blank"},
        {"Converted: inside Nigeria range"},
        {"Empty: NaN placeholder"},
        {"Empty: unreadable text"},
        {"Empty: zero"},
        {"Review: outside Nigeria range"},
        {"Valid: inside Nigeria range"}
    }
)
```

## 64_estimated_quantity_categories.txt

```DAX
Estimated Quantity Categories = 
DATATABLE(
    "Category", STRING,
    {
        {"Positive Quantity"},
        {"Zero Quantity"},
        {"Blank"},
        {"Other / Requires Review"}
    }
)
```

## 65_calender.txt

```DAX
Calender = ADDCOLUMNS(CALENDAR(MIN('oil_spill incidents_for_analysis'[incidentdate]),MAX('oil_spill incidents_for_analysis'[incidentdate])),"Year", YEAR([Date]), "Month", FORMAT([Date], "MMM"), "Month Number", MONTH([Date]))
```
