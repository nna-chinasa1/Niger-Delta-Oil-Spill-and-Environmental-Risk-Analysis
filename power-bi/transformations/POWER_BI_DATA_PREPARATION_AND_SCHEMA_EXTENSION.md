# Power BI data preparation and schema extension

## Schema progression

The PostgreSQL analysis view `oil_spill.incidents_for_analysis` was exported to Power BI with **81 columns**. Seven additional columns were then created in Power BI Power Query, resulting in a Power BI working table with **88 columns**.

| Stage | Column count | Description |
|---|---:|---|
| PostgreSQL analysis-view export | 81 | Columns supplied to Power BI from `oil_spill.incidents_for_analysis`. |
| Power BI Power Query additions | +7 | Derived fields for remediation and facility analysis. |
| Power BI working table | **88** | Result after the seven additions. |

The 88-column figure describes the resulting table. It does not include separate semantic-model objects such as DAX measures or calculated tables in the column count.

## Seven added columns

The following names and transformation descriptions are based on the supplied M-code expressions. The exact source spelling `facility_type_normalised` (British English) is retained.

| No. | Added column | Input field(s) | Transformation purpose |
|---:|---|---|---|
| 1 | `remediation_category` | `remediation_clean` | Classifies remediation descriptions into broad groups, including bioremediation, RENA, natural attenuation/MNA, landfarming/soil treatment, physical/manual/mechanical methods, other treatment methods, not applicable, not recorded, and unclassified/scope descriptions. |
| 2 | `remediation_method_detail` | `remediation_clean` | Assigns a more specific remediation-method label, including AABT, biosparging, RENA, natural attenuation/MNA, bioremediation, landfarming, windrowing, soil treatment, physical removal, chemical/bio-enzyme treatment, nutrient application, thermal treatment, immobilization and recycling. |
| 3 | `combined_method_indicator` | `remediation_clean` | Identifies descriptions that indicate more than one remediation approach, while distinguishing not-recorded and not-applicable descriptions. |
| 4 | `facility_type_normalised` | `typeoffacility` | Converts the source facility description to text, removes non-printing characters and trims surrounding whitespace, then converts it to uppercase. |
| 5 | `facility_type_clean` | `facility_type_normalised` | Standardises recognised facility-type variants and spelling errors into consistent labels, such as Gas Line, Export Line, Delivery Line, Trunk Line, Flow Line, Wellhead, Barge and Single Point Mooring. Unmatched values are retained, with other descriptions handled separately. |
| 6 | `facility_category` | `facility_type_normalised` | Groups facility descriptions into broader analytical classes, including pipeline/flowline infrastructure, production and processing facilities, storage and drainage infrastructure, marine/loading infrastructure, equipment/mechanical components, environmental/discharge locations and operational-activity descriptions. |
| 7 | `facility_classification_status` | `facility_type_normalised`, `facility_category`, `facility_type_clean` | Records whether a facility value is not recorded, an unclassified abbreviation, a specified/unspecified other value, standardised, or retained for review. |

## Transformation sequence and dependencies

The exported expressions show dependencies between the added fields:

1. `facility_type_normalised` is derived from the source `typeoffacility` field.
2. `facility_type_clean` and `facility_category` use the normalised facility value.
3. `facility_classification_status` references the normalised value, category and cleaned facility value.
4. The three remediation fields are derived from `remediation_clean`.

The exact query-step names in the M expressions (for example, `Added Custom2`, `Added Custom3` and `Added Custom4`) are retained in the source snippets. The active queries have been checked in Power BI Desktop, as confirmed by the project owner.

## How the added fields support the report

- **Remediation analysis:** `remediation_category` supports higher-level comparison; `remediation_method_detail` preserves more specific method distinctions; `combined_method_indicator` identifies records describing combined approaches.
- **Facility analysis:** the normalised and cleaned facility fields reduce variation in source descriptions; `facility_category` supports broader grouping; `facility_classification_status` makes the classification outcome visible for review.

## Interpretation and data-quality cautions

- These are rule-based classifications of recorded text. They do not independently validate whether the described remediation method was implemented or successful.
- A category is determined by keyword and condition order in the M expression. Where a description contains terms matching more than one condition, the first matching condition takes precedence.
- `facility_type_normalised` is a text-normalisation step; it does not itself resolve every spelling variant or establish the correct physical asset type.
- `facility_type_clean` standardises recognised values, while unmatched values may remain as their normalised text. A retained value should not automatically be interpreted as a verified facility classification.
- `facility_classification_status` includes a `Retained - Review` outcome in the supplied expression. This is a review status, not confirmation that the source description is correct.
- The M-code export documents the logic. The project owner confirms that the active Power Query queries were checked in Power BI Desktop. The seven snippets document the seven added columns; they are not presented as a complete inventory of every query in the Power BI project.

## Source files

The transformations are documented from these exported snippets in `POWER_QUERY_TRANSFORMATIONS.md`:

- `66_remediation_category.txt`
- `67_remediation_method_datail.txt`
- `68_combined_method_indicator.txt`
- `69_facility_type_norrmalized.txt`
- `70_facility_type_clean.txt`
- `71_facility_category.txt`
- `72_facility_classification_status.txt`
