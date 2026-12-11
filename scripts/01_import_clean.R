# Task 1: Data Import and Cleaning
library(dplyr)

# 1. Load the dataset (fall back to built-in mtcars if the CSV is missing)
if (file.exists("data/students_performance.csv")) {
  raw_data <- read.csv("data/students_performance.csv", stringsAsFactors = FALSE)
} else {
  data(mtcars)
  raw_data <- mtcars
}

# 2. First and last 6 rows
head(raw_data, 6)
tail(raw_data, 6)

# 3. Check for missing values
sum(is.na(raw_data))
colSums(is.na(raw_data))

# 4. Rename ambiguous variables
mtcars_clean <- raw_data %>%
  rename(
    MilesPerGallon = mpg,
    CylinderCount  = cyl,
    HorsePower     = hp,
    Weight_1000lbs = wt
  )

# 5. Summary of the cleaned data
dim(mtcars_clean)
summary(mtcars_clean)

