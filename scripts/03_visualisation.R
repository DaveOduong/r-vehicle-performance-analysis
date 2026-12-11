# Task 3: Data Visualization with ggplot2
library(ggplot2)
library(dplyr)

# Re-use the cleaned data from Task 1
source("scripts/01_import_clean.R")

# Folder for the saved images
dir.create("figures", showWarnings = FALSE)

# Cylinders are categories (4, 6, 8), not a measurement, so make them a factor
plot_df <- mtcars_clean %>%
  mutate(CylinderCount = factor(CylinderCount, levels = c(4, 6, 8)))

# 1. Histogram: distribution of one continuous variable
p_hist <- ggplot(plot_df, aes(x = MilesPerGallon)) +
  geom_histogram(binwidth = 3, fill = "#2b6cb0", color = "white") +
  labs(
    title = "Distribution of Fuel Economy (MPG)",
    x = "Miles Per Gallon (MPG)",
    y = "Number of Vehicles"
  ) +
  theme_minimal()

# 2. Boxplot: a continuous variable across categories
p_box <- ggplot(plot_df, aes(x = CylinderCount, y = MilesPerGallon, fill = CylinderCount)) +
  geom_boxplot(show.legend = FALSE) +
  labs(
    title = "Fuel Economy by Cylinder Count",
    x = "Cylinder Count",
    y = "Miles Per Gallon (MPG)"
  ) +
  theme_minimal()

# 3. Scatterplot: relationship between two numeric variables
p_scatter <- ggplot(plot_df, aes(x = Weight_1000lbs, y = MilesPerGallon)) +
  geom_point(color = "#1a202c", size = 2.5) +
  geom_smooth(method = "lm", formula = y ~ x, se = TRUE, color = "#c53030") +
  labs(
    title = "Vehicle Weight vs. Fuel Economy",
    x = "Weight (1,000 lbs)",
    y = "Miles Per Gallon (MPG)"
  ) +
  theme_minimal()

# Show the plots
print(p_hist)
print(p_box)
print(p_scatter)

# Save the plots as image files
ggsave("figures/histogram_mpg.png",      p_hist,    width = 7, height = 5, dpi = 300)
ggsave("figures/boxplot_cylinders.png",  p_box,     width = 7, height = 5, dpi = 300)
ggsave("figures/scatter_weight_mpg.png", p_scatter, width = 7, height = 5, dpi = 300)

