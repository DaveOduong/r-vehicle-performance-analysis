# Task 5: Regression Analysis
library(ggplot2)
library(patchwork)

# Re-use the cleaned data from Task 1
source("scripts/01_import_clean.R")

dir.create("figures", showWarnings = FALSE)
dir.create("results", showWarnings = FALSE)

# 1. Simple linear regression: MPG predicted by weight
simple_model <- lm(MilesPerGallon ~ Weight_1000lbs, data = mtcars_clean)
print(summary(simple_model))

# 2. Multiple linear regression: add horsepower and cylinders
#    factor() tells R that cylinders are categories, not a measurement
multi_model <- lm(
  MilesPerGallon ~ Weight_1000lbs + HorsePower + factor(CylinderCount),
  data = mtcars_clean
)
print(summary(multi_model))

# 3. Compare the two models
cat("\nSimple   R2:", round(summary(simple_model)$r.squared, 3),
    " Adjusted R2:", round(summary(simple_model)$adj.r.squared, 3), "\n")
cat("Multiple R2:", round(summary(multi_model)$r.squared, 3),
    " Adjusted R2:", round(summary(multi_model)$adj.r.squared, 3), "\n")

# 4. Diagnostic plots with ggplot2
diag_df <- data.frame(
  Car         = rownames(mtcars_clean),
  Fitted      = fitted(multi_model),
  Residual    = resid(multi_model),
  StdResid    = rstandard(multi_model),
  Theoretical = qqnorm(rstandard(multi_model), plot.it = FALSE)$x
)

# Flag cars whose standardised residual is beyond +/- 2
diag_df$Unusual <- abs(diag_df$StdResid) > 2

# Residuals vs Fitted: checks linearity and constant variance
p_resid <- ggplot(diag_df, aes(x = Fitted, y = Residual)) +
  geom_hline(yintercept = 0, linetype = "dashed", color = "grey40") +
  geom_point(aes(color = Unusual), size = 2.8) +
  geom_smooth(method = "loess", formula = y ~ x, se = FALSE,
              color = "#c53030", linewidth = 0.8) +
  geom_text(data = subset(diag_df, Unusual), aes(label = Car),
            hjust = 1.1, vjust = -0.5, size = 3) +
  scale_color_manual(values = c("FALSE" = "#2b6cb0", "TRUE" = "#c53030"), guide = "none") +
  labs(title = "Residuals vs Fitted",
       subtitle = "Random scatter around 0 supports linearity",
       x = "Fitted values (predicted MPG)", y = "Residuals") +
  theme_minimal()

# Normal Q-Q: checks that residuals are roughly normal
p_qq <- ggplot(diag_df, aes(x = Theoretical, y = StdResid)) +
  geom_abline(intercept = 0, slope = 1, linetype = "dashed", color = "grey40") +
  geom_point(aes(color = Unusual), size = 2.8) +
  geom_text(data = subset(diag_df, Unusual), aes(label = Car),
            hjust = 1.1, vjust = -0.5, size = 3) +
  scale_color_manual(values = c("FALSE" = "#2b6cb0", "TRUE" = "#c53030"), guide = "none") +
  labs(title = "Normal Q-Q Plot",
       subtitle = "Points close to the line support normal residuals",
       x = "Theoretical quantiles", y = "Standardised residuals") +
  theme_minimal()

# Stack the two plots (/ puts one above the other)
p_diag <- p_resid / p_qq +
  plot_annotation(
    title   = "Diagnostics for the multiple regression model",
    caption = "Red points: cars with |standardised residual| > 2"
  )

print(p_diag)
ggsave("figures/regression_diagnostics.png", p_diag, width = 7, height = 10, dpi = 300)

# 5. Save the model summaries as a text file
capture.output(
  cat("SIMPLE MODEL: MilesPerGallon ~ Weight_1000lbs\n"),
  print(summary(simple_model)),
  cat("\nMULTIPLE MODEL: MilesPerGallon ~ Weight_1000lbs + HorsePower + factor(CylinderCount)\n"),
  print(summary(multi_model)),
  file = "results/regression_summaries.txt"
)

