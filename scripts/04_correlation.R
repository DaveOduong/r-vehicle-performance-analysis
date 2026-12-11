# Task 4: Correlation Analysis
library(ggplot2)
library(reshape2)

# Re-use the cleaned data from Task 1
source("scripts/01_import_clean.R")

dir.create("figures", showWarnings = FALSE)
dir.create("results", showWarnings = FALSE)

# Four numeric variables to compare (disp = engine displacement)
num_vars <- mtcars_clean[, c("MilesPerGallon", "HorsePower", "Weight_1000lbs", "disp")]

# 1. Correlation matrices
pearson_mat  <- cor(num_vars, method = "pearson")
spearman_mat <- cor(num_vars, method = "spearman")

cat("Pearson Correlation Matrix:\n")
print(round(pearson_mat, 3))

cat("\nSpearman Correlation Matrix:\n")
print(round(spearman_mat, 3))

# 2. Formal tests for MPG vs weight (gives a p-value and confidence interval)
cor.test(mtcars_clean$MilesPerGallon, mtcars_clean$Weight_1000lbs, method = "pearson")
cor.test(mtcars_clean$MilesPerGallon, mtcars_clean$Weight_1000lbs, method = "spearman", exact = FALSE)

# 3. Heatmap of the Pearson matrix
melted_corr <- melt(round(pearson_mat, 2))

p_corr <- ggplot(melted_corr, aes(x = Var1, y = Var2, fill = value)) +
  geom_tile(color = "white") +
  geom_text(aes(label = value), color = "black", size = 3.5) +
  scale_fill_gradient2(low = "#2b6cb0", mid = "white", high = "#c53030",
                       midpoint = 0, limits = c(-1, 1)) +
  labs(title = "Pearson Correlation Heatmap", x = NULL, y = NULL, fill = "r") +
  theme_minimal()

print(p_corr)

# 4. Save the heatmap and both matrices
ggsave("figures/correlation_heatmap.png", p_corr, width = 7, height = 5, dpi = 300)
write.csv(round(pearson_mat, 3),  "results/pearson_matrix.csv")
write.csv(round(spearman_mat, 3), "results/spearman_matrix.csv")

