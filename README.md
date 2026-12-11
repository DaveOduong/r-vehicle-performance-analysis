# Exploratory and Regression Analysis of Vehicle Performance

An R project analysing the built-in `mtcars` dataset: data cleaning, descriptive
statistics, visualisation, correlation and regression.

Author: Your Name

## Project progress

| Task | Description | Status |
|------|-------------|--------|
| 1 | Data import and cleaning | Done |
| 2 | Descriptive statistics | Done |
| 3 | Data visualisation | Done |
| 4 | Correlation analysis | Done |
| 5 | Regression analysis | Done |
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

## Task 3: Data visualisation

**Script:** `scripts/03_visualisation.R`  
**Output:** `figures/`

Three `ggplot2` charts, each with a title, axis labels and a clean theme:

| Plot | What it shows |
|------|---------------|
| Histogram of MPG | Most cars fall between about 15 and 22 mpg, with a few efficient cars above 30 mpg |
| Boxplot of MPG by cylinders | Median fuel economy falls as cylinders rise from 4 to 6 to 8 |
| Scatterplot of weight vs MPG | Heavier cars tend to have lower MPG (negative linear trend) |

![Histogram](figures/histogram_mpg.png)
![Boxplot](figures/boxplot_cylinders.png)
![Scatterplot](figures/scatter_weight_mpg.png)

## Task 4: Correlation analysis

**Script:** `scripts/04_correlation.R`  
**Output:** `figures/correlation_heatmap.png`, `results/pearson_matrix.csv`, `results/spearman_matrix.csv`

Computed Pearson and Spearman correlations for `MilesPerGallon`, `HorsePower`,
`Weight_1000lbs` and `disp`, tested MPG vs weight with `cor.test()`, and drew a heatmap.

![Correlation heatmap](figures/correlation_heatmap.png)

**Interpretation:** Fuel economy has strong negative correlations with weight, horsepower
and engine displacement: heavier, more powerful cars with bigger engines get fewer miles
per gallon. Weight and displacement are strongly positively correlated, so these predictors
carry overlapping information. Spearman and Pearson agree closely, so the relationships are
strong and consistently monotonic. Correlation does not prove causation.

## Task 5: Regression analysis

**Script:** `scripts/05_regression.R`  
**Output:** `figures/regression_diagnostics.png`, `results/regression_summaries.txt`

Two models predicting `MilesPerGallon`:

| Model | Formula | R² | Adjusted R² |
|-------|---------|----|-------------|
| Simple | `MilesPerGallon ~ Weight_1000lbs` | YOUR NUMBER | YOUR NUMBER |
| Multiple | `MilesPerGallon ~ Weight_1000lbs + HorsePower + factor(CylinderCount)` | YOUR NUMBER | YOUR NUMBER |

![Regression diagnostics](figures/regression_diagnostics.png)

**Interpretation:**
- In the simple model, each extra 1,000 lbs of weight is associated with an average
  change of YOUR SLOPE mpg (p < 0.001).
- The multiple model explains more variance (adjusted R² rose from YOUR NUMBER to YOUR NUMBER).
  Each coefficient is the effect of that predictor holding the others constant.
  Because weight, horsepower and cylinders are correlated (see Task 4), some predictors
  that are strong on their own can lose significance once the others are included.
- Diagnostics: the residuals vs fitted plot shows a mild curve in the trend line,
  suggesting the straight-line fit is not perfect. The Q-Q plot follows the line closely
  except in the upper tail, where Toyota Corolla, Fiat 128 and Chrysler Imperial have
  larger positive residuals (the model underestimates their MPG). With only 32
  observations these departures are modest, so results should be interpreted with caution.