# Exploratory and Regression Analysis of Vehicle Performance

An R project analysing the built-in `mtcars` dataset: data cleaning, descriptive
statistics, visualisation, correlation and regression.

Author: Your Name

## Project progress

| Task | Description | Status |
|------|-------------|--------|
| 1 | Data import and cleaning | Done |
| 2 | Descriptive statistics | Done |
| 3 | Data visualisation | To do |
| 4 | Correlation analysis | To do |
| 5 | Regression analysis | To do |
| 6 | Report (R Markdown) | To do |

## Task 1: Data import and cleaning

**Script:** `scripts/01_import_clean.R`

What it does:
1. Loads `data/students_performance.csv` if it exists, otherwise uses R's built-in `mtcars`.
2. Prints the first and last 6 rows with `head()` and `tail()`.
3. Checks for missing values with `is.na()`. There are 0, so no imputation was needed.
4. Renames unclear column names to readable ones:

| Original | New name |
|----------|----------|
| `mpg` | `MilesPerGallon` |
| `cyl` | `CylinderCount` |
| `hp`  | `HorsePower` |
| `wt`  | `Weight_1000lbs` |

Result: the cleaned dataset has 32 rows (cars) and 11 columns (variables).

## How to run

1. Open the project in RStudio (so the working directory is the project root).
2. Install the package: `install.packages("dplyr")`
3. Run the script: `source("scripts/01_import_clean.R")`

## Tools

R, RStudio, `dplyr`, Git and GitHub.
## Task 2: Descriptive statistics

**Script:** `scripts/02_descriptive_stats.R`  
**Output:** `results/descriptive_stats.csv`

Computed the mean, median, standard deviation, variance and IQR for
`MilesPerGallon`, `HorsePower` and `Weight_1000lbs`, using `summary()` and
`dplyr::summarise()`.

| Statistic | MilesPerGallon | HorsePower | Weight_1000lbs |
|---|---|---|---|
| Mean | 20.09 | 146.69 | 3.22 |
| Median | 19.20 | 123.00 | 3.33 |
| SD | 6.03 | 68.56 | 0.98 |
| Variance | 36.32 | 4700.87 | 0.96 |
| IQR | 7.38 | 83.50 | 1.03 |

**Interpretation:** Fuel economy averages about 20 mpg, with a mean slightly above the
median, which suggests a mild right skew. Horsepower varies widely (SD about 69 hp),
so the fleet mixes ordinary and high-power cars. Weight is fairly tightly clustered
around 3.2 thousand lbs.