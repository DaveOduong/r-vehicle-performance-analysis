# Task 2: Descriptive Statistics
library(dplyr)

# Re-use the cleaned data from Task 1 (source() runs that script for us)
source("scripts/01_import_clean.R")

# The three variables we will describe
vars <- c("MilesPerGallon", "HorsePower", "Weight_1000lbs")

# 1. summary() gives min, quartiles, median, mean and max
summary(mtcars_clean[, vars])

# 2. dplyr::summarise() for individual statistics (MilesPerGallon shown)
mtcars_clean %>%
  summarise(
    Mean   = mean(MilesPerGallon),
    Median = median(MilesPerGallon),
    SD     = sd(MilesPerGallon),
    Var    = var(MilesPerGallon),
    IQR    = IQR(MilesPerGallon)
  )

# 3. Comparison table for all three variables
stats_table <- data.frame(
  Statistic = c("Mean", "Median", "Standard Deviation", "Variance", "IQR"),
  sapply(mtcars_clean[, vars], function(x) {
    round(c(mean(x), median(x), sd(x), var(x), IQR(x)), 2)
  })
)
print(stats_table)

# 4. Save the table so we have a record of the result
dir.create("results", showWarnings = FALSE)
write.csv(stats_table, "results/descriptive_stats.csv", row.names = FALSE)

