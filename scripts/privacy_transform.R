library(dplyr)
library(readr)
library(digest)

# =========================================================
# Privacy Transform for Dummy EHR Sepsis Dataset
# =========================================================

# Script ini menunjukkan contoh perlindungan privasi data kesehatan.
# Dataset yang digunakan tetap dummy, tetapi langkah ini dibuat sebagai simulasi jika pipeline diterapkan pada data EHR nyata.


# 1. Load processed data
ehr_data <- read_csv(
  "data/processed/ehr_sepsis_clean_refactored.csv",
  show_col_types = FALSE
)

# 2. Mask direct identifier
privacy_data <- ehr_data %>%
  mutate(
    patient_hash = sapply(patient_id, digest, algo = "sha256")
  ) %>%
  select(-patient_id)

# 3. Generalize quasi-identifier
privacy_data <- privacy_data %>%
  mutate(
    age_group = case_when(
      age < 30 ~ "18-29",
      age < 45 ~ "30-44",
      age < 60 ~ "45-59",
      TRUE ~ "60+"
    )
  ) %>%
  select(-age)

# 4. Simple k-anonymity check
k_anonymity_check <- privacy_data %>%
  count(age_group, sex, name = "group_size") %>%
  arrange(group_size)

# 5. Save privacy-preserved output
write_csv(
  privacy_data,
  "data/processed/ehr_sepsis_privacy_preserved.csv"
)

write_csv(
  k_anonymity_check,
  "data/processed/k_anonymity_check.csv"
)