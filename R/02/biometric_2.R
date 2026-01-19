# Install and load necessary libraries
if (!"tidyverse" %in% rownames(installed.packages())) {
  install.packages(tidyverse)
}
library(tidyverse)

if (!"stringdist" %in% rownames(installed.packages())) {
  install.packages("stringdist")
}
library(stringdist)

# Load necessary data to be cleaned.
load("data/biometric/biometric.RData")

# Load all necessary other data.
source("R/02/load_states_districts.R")

# Fix the data column in the dataset.
biometric$date <- dmy(biometric$date)

# =============== State Fix ===============
biometric$state <- biometric$state |>
  str_replace_all("&", "and") |>
  str_squish() |>
  str_to_lower() |>
  str_to_title()

biometric <- biometric |>
  mutate(
    state = case_match(
      state,
      # Standardizing West Bengal
      c("West Bangal", "Westbengal") ~ "West Bengal",
      # Handling legacy names
      "Orissa" ~ "Odisha",
      "Uttaranchal" ~ "Uttarakhand",
      "Pondicherry" ~ "Puducherry",
      # Fixing typos/spacing
      "Tamilnadu" ~ "Tamil Nadu",
      "Chhatisgarh" ~ "Chhattisgarh",
      # Handling the Union Territory merger
      c("Dadra And Nagar Haveli", "Daman And Diu") ~ "Dadra And Nagar Haveli And Daman And Diu",
      # Keep everything else as it is
      .default = state
    )
  )

# ========================= District =========================
biometric <- biometric[!biometric$district == "?", ]

biometric$district <- biometric$district |>
  str_replace_all("[[:punct:]]", " ") |>
  str_to_lower() |>
  str_to_title() |>
  str_squish()

biometric <- biometric |>
  mutate(
    district = case_match(
      district,
      "Andamans" ~ "South Andaman",
      "Nicobar" ~ "Nicobars",
      c("Anantapur", "Ananthapur") ~ "Ananthapuramu",
      "Dr B R Ambedkar Konaseema" ~ "Dr. B.R. Ambedkar Konaseema",
      "N T R" ~ "Ntr",
      "Y S R" ~ "Y.S.R. Kadapa",
      .default = district
    )
  )


# for (state in states$states) {
#   data_set <- biometric[biometric$state == state, ]
#   output_path <- file.path(paste0("temp/data/", state, ".csv"))
#   write.csv(data_set, output_path, row.names = FALSE)
# }
# rm(data_set, output_path, state)



# 
# biometric[biometric$district ==sort(unique(biometric[biometric$state == all_states[2],]$district))[!sort(unique(biometric[biometric$state == all_states[2],]$district)) %in% c("Alluri Sitharama Raju","Anakapalli","Ananthapuramu","Annamayya","Bapatla","Chittoor","Dr. B.R. Ambedkar Konaseema","East Godavari","Eluru","Guntur","Kakinada","Krishna","Kurnool","Nandyal","Ntr","Palnadu","Parvathipuram Manyam","Prakasam","Sri Potti Sriramulu Nellore","Sri Sathya Sai","Srikakulam","Tirupati", "Visakhapatnam","Vizianagaram","West Godavari","Y.S.R. Kadapa")],]
