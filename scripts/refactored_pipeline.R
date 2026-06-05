library(dplyr)
library(readr)

# 1. Load Data
load_ehr_data <- function(file_path) {
  read_csv(file_path, show_col_types = FALSE)
}

# 2. Clean Clinical Data
clean_clinical_data <- function(data) {
  data %>%
    filter(age >= 18) %>%
    filter(
      !is.na(temperature_c),
      !is.na(heart_rate),
      !is.na(systolic_bp),
      !is.na(respiratory_rate),
      !is.na(wbc),
      !is.na(lactate)
    )
}

# 3. Create Clinical Risk Indicators
create_sepsis_risk_indicators <- function(data) {
  data %>%
    mutate(
      fever_flag = temperature_c > 38,
      tachycardia_flag = heart_rate > 100,
      hypotension_flag = systolic_bp < 90,
      tachypnea_flag = respiratory_rate > 22,
      high_wbc_flag = wbc > 12,
      high_lactate_flag = lactate > 2
    )
}

# 4. Calculate Sepsis Risk Score
calculate_sepsis_risk_score <- function(data) {
  data %>%
    mutate(
      sepsis_risk_score =
        fever_flag +
        tachycardia_flag +
        hypotension_flag +
        tachypnea_flag +
        high_wbc_flag +
        high_lactate_flag,
      
      risk_category = case_when(
        sepsis_risk_score >= 4 ~ "High Risk",
        sepsis_risk_score >= 2 ~ "Moderate Risk",
        TRUE ~ "Low Risk"
      )
    )
}

# 5. Run Pipeline
raw_ehr_data <- load_ehr_data("data/raw/ehr_sepsis_sample.csv")

processed_ehr_data <- raw_ehr_data %>%
  clean_clinical_data() %>%
  create_sepsis_risk_indicators() %>%
  calculate_sepsis_risk_score()

write_csv(
  processed_ehr_data,
  "data/processed/ehr_sepsis_clean_refactored.csv"
)