# Task 5: Regression Analysis

# Re-use the cleaned data from Task 1
source("scripts/01_import_clean.R")

dir.create("figures", showWarnings = FALSE)
dir.create("results", showWarnings = FALSE)

# 1. Simple linear regression: MPG predicted by weight
simple_model <- lm(MilesPerGallon ~ Weight_1000lbs, data = mtcars_clean)
summary(simple_model)

# 2. Multiple linear regression: add horsepower and cylinders
#    factor() tells R that cylinders are categories, not a measurement
multi_model <- lm(
  MilesPerGallon ~ Weight_1000lbs + HorsePower + factor(CylinderCount),
  data = mtcars_clean
)
summary(multi_model)

# 3. Compare the two models
cat("Simple   R2:", round(summary(simple_model)$r.squared, 3),
    " Adjusted R2:", round(summary(simple_model)$adj.r.squared, 3), "\n")
cat("Multiple R2:", round(summary(multi_model)$r.squared, 3),
    " Adjusted R2:", round(summary(multi_model)$adj.r.squared, 3), "\n")

# 4. Diagnostic plots: residuals vs fitted, and normal Q-Q
png("figures/regression_diagnostics.png", width = 1600, height = 800, res = 150)
par(mfrow = c(1, 2))
plot(multi_model, which = 1)
plot(multi_model, which = 2)
par(mfrow = c(1, 1))
dev.off()

# Show them on screen too
par(mfrow = c(1, 2))
plot(multi_model, which = 1)
plot(multi_model, which = 2)
par(mfrow = c(1, 1))

# 5. Save the model summaries as text
capture.output(
  cat("SIMPLE MODEL\n"), summary(simple_model),
  cat("\nMULTIPLE MODEL\n"), summary(multi_model),
  file = "results/regression_summaries.txt"
)

