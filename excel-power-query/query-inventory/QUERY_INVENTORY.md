# Query Inventory and Dependency Notes

This inventory corresponds to the 60 standalone M expressions in this package. Query names are preserved from the workbook.

Total extracted query definitions: **60**.

| # | Query | Folder | Approximate query references |
|---:|---|---|---|
| 1 | `raw_nosdra` | `01_Source_and_Staging` | None detected |
| 2 | `stg_nosdra` | `01_Source_and_Staging` | `raw_nosdra`, `fnParseDate`, `fnParseCoord`, `fnCleanState`, `lkp_lga`, `lkp_company`, `lkp_category`, `fnPlaceholder`, `fnQuantity`, `fnArea` |
| 3 | `blank_profile_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 4 | `profile_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 5 | `token_check_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 6 | `token_check_all` | `02_Data_Profiling` | `raw_nosdra` |
| 7 | `code_values_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 8 | `date_profile_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 9 | `quantity_class_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 10 | `quantity_oddities_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 11 | `coordinate_classes_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 12 | `duplicate_candidates_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 13 | `state_values_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 14 | `lga_variants_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 15 | `lga_keys_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 16 | `company_keys_raw` | `02_Data_Profiling` | `raw_nosdra` |
| 17 | `check_step1_nulls` | `03_Cleaning_Validation` | `stg_nosdra`, `blank_profile_raw` |
| 18 | `check_step1_breaks` | `03_Cleaning_Validation` | `raw_nosdra`, `stg_nosdra` |
| 19 | `check_step2_flags` | `03_Cleaning_Validation` | `stg_nosdra` |
| 20 | `fnParseDate` | `04_Date_and_Coordinate_Functions` | None detected |
| 21 | `date_repair_log` | `04_Date_and_Coordinate_Functions` | `raw_nosdra`, `fnParseDate` |
| 22 | `check_step3_dates` | `03_Cleaning_Validation` | `stg_nosdra` |
| 23 | `fnParseCoord` | `04_Date_and_Coordinate_Functions` | None detected |
| 24 | `check_step4_coords` | `03_Cleaning_Validation` | `stg_nosdra` |
| 25 | `lkp_state` | `05_Geographic_Lookups_and_Functions` | None detected |
| 26 | `fnCleanState` | `05_Geographic_Lookups_and_Functions` | `lkp_state` |
| 27 | `check_step5_states` | `03_Cleaning_Validation` | `stg_nosdra` |
| 28 | `check_step5_samples` | `03_Cleaning_Validation` | `stg_nosdra` |
| 29 | `lkp_lga` | `05_Geographic_Lookups_and_Functions` | None detected |
| 30 | `check_step6_lga` | `03_Cleaning_Validation` | `stg_nosdra` |
| 31 | `check_step6_basis` | `03_Cleaning_Validation` | `stg_nosdra` |
| 32 | `lga_not_in_lookup` | `03_Cleaning_Validation` | `stg_nosdra` |
| 33 | `lkp_company` | `05_Geographic_Lookups_and_Functions` | None detected |
| 34 | `check_step7_company` | `03_Cleaning_Validation` | `stg_nosdra` |
| 35 | `lkp_category` | `06_Category_and_Habitat_Lookups` | None detected |
| 36 | `check_step8_cause` | `03_Cleaning_Validation` | `stg_nosdra` |
| 37 | `check_step8_contaminant` | `03_Cleaning_Validation` | `stg_nosdra` |
| 38 | `check_step8_cause_other` | `03_Cleaning_Validation` | `stg_nosdra` |
| 39 | `check_step8_contaminant_other` | `03_Cleaning_Validation` | `stg_nosdra` |
| 40 | `check_step8_habitat` | `03_Cleaning_Validation` | `stg_nosdra` |
| 41 | `check_step8_habitat_other` | `03_Cleaning_Validation` | `stg_nosdra` |
| 42 | `fnPlaceholder` | `07_Reusable_Cleaning_Functions` | None detected |
| 43 | `check_step9_placeholders` | `03_Cleaning_Validation` | `stg_nosdra` |
| 44 | `check_step9_cleanup` | `03_Cleaning_Validation` | `stg_nosdra` |
| 45 | `check_step9_remediation` | `03_Cleaning_Validation` | `stg_nosdra` |
| 46 | `check_step9_na` | `03_Cleaning_Validation` | `stg_nosdra` |
| 47 | `fnQuantity` | `07_Reusable_Cleaning_Functions` | None detected |
| 48 | `check_step10_estqty` | `03_Cleaning_Validation` | `stg_nosdra` |
| 49 | `check_step10_estqty_review` | `03_Cleaning_Validation` | `stg_nosdra` |
| 50 | `check_step10_qrec` | `03_Cleaning_Validation` | `stg_nosdra` |
| 51 | `check_step10_qrec_review` | `03_Cleaning_Validation` | `stg_nosdra` |
| 52 | `check_step10_commas` | `03_Cleaning_Validation` | `stg_nosdra` |
| 53 | `comma_repair_log` | `03_Cleaning_Validation` | `stg_nosdra` |
| 54 | `fnArea` | `07_Reusable_Cleaning_Functions` | None detected |
| 55 | `check_step10_area` | `03_Cleaning_Validation` | `stg_nosdra` |
| 56 | `check_step10_area_review` | `03_Cleaning_Validation` | `stg_nosdra` |
| 57 | `check_step11_schema` | `03_Cleaning_Validation` | `stg_nosdra` |
| 58 | `clean_incidents` | `01_Source_and_Staging` | `stg_nosdra` |
| 59 | `check_step11_final` | `03_Cleaning_Validation` | `clean_incidents` |
| 60 | `export_clean_incidents` | `01_Source_and_Staging` | `clean_incidents` |

## Interpretation

Dependency references are detected by matching query names in the M text. This is a navigation aid, not a complete Power Query dependency graph. Function calls, quoted identifiers, parameters and indirect references may require confirmation in Power Query Editor. The inventory does not report refresh status or prove that validation outputs are exception-free.
