# Install and load necessary libraries
if (!"tidyverse" %in% rownames(installed.packages())) {
  install.packages(tidyverse)
}
library(tidyverse)

load("data/demographic/demographic.RData")

# Fix the data column in the dataset.
demographic$date <- dmy(demographic$date)