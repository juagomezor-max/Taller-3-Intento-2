# 02_process_data.R
# Script to process and analyze simulated data
# This script loads raw data, performs analysis, and saves processed results

# Load required libraries
suppressPackageStartupMessages({
  library(dplyr)
})

# Source analysis and table functions
source("src/analysis_functions.R")
source("src/table_functions.R")

cat("========================================\n")
cat("  Data Processing & Analysis Script\n")
cat("========================================\n\n")

# Create output directory if it doesn't exist
if (!dir.exists("data/processed")) {
  dir.create("data/processed", recursive = TRUE)
}

# ============================================
# 1. RANDOM WALK ANALYSIS
# ============================================
cat("[1/3] Analyzing random walk data...\n")

# Load data
random_walk_data <- read.csv("data/raw/random_walk_data.csv")
cat(sprintf("  Loaded %d observations\n", nrow(random_walk_data)))

# Calculate statistics
walk_stats <- calculate_walk_statistics(random_walk_data)

# Save processed statistics
write.csv(walk_stats$by_simulation, 
          "data/processed/walk_stats_by_simulation.csv", 
          row.names = FALSE)
write.csv(walk_stats$by_step, 
          "data/processed/walk_stats_by_step.csv", 
          row.names = FALSE)
cat("  ✓ Statistics calculated and saved\n")

# Perform hypothesis test
test_results <- test_final_positions(walk_stats$by_simulation)
cat(sprintf("  ✓ Hypothesis test: mean final position = %.3f (p = %.4f)\n",
            test_results$mean_estimate, test_results$p_value))

# Create and save summary table
summary_table <- create_summary_table(walk_stats)
save_table(summary_table, "random_walk_summary.csv")

# Create and save test results table
test_table <- create_test_table(test_results)
save_table(test_table, "hypothesis_test_results.csv")

# ============================================
# 2. EXPONENTIAL GROWTH ANALYSIS
# ============================================
cat("\n[2/3] Analyzing exponential growth data...\n")

# Load data
exp_growth_data <- read.csv("data/raw/exponential_growth_data.csv")
cat(sprintf("  Loaded %d observations\n", nrow(exp_growth_data)))

# Fit exponential model
model_results <- fit_exponential_model(exp_growth_data)
cat(sprintf("  ✓ Model fit: growth rate = %.4f (true = 0.0500)\n", 
            model_results$growth_rate))
cat(sprintf("  ✓ R² = %.4f\n", model_results$r_squared))

# Save processed data with predictions
write.csv(model_results$data_with_predictions,
          "data/processed/exponential_growth_fitted.csv",
          row.names = FALSE)

# Create and save model table
model_table <- create_model_table(model_results)
save_table(model_table, "exponential_model_parameters.csv")

# ============================================
# 3. CORRELATION ANALYSIS
# ============================================
cat("\n[3/3] Analyzing correlated data...\n")

# Load data
correlated_data <- read.csv("data/raw/correlated_data.csv")
cat(sprintf("  Loaded %d observations\n", nrow(correlated_data)))

# Perform correlation analysis
cor_results <- analyze_correlation(correlated_data)
cat(sprintf("  ✓ Pearson correlation = %.3f (p < 0.001)\n", 
            cor_results$pearson_cor))
cat(sprintf("  ✓ R² = %.3f (%.1f%% variance explained)\n", 
            cor_results$r_squared, cor_results$r_squared * 100))

# Save processed data with predictions
write.csv(cor_results$data_with_fit,
          "data/processed/correlation_analysis.csv",
          row.names = FALSE)

# Create and save correlation table
cor_table <- create_correlation_table(cor_results)
save_table(cor_table, "correlation_statistics.csv")

# ============================================
# SAVE ANALYSIS SUMMARY
# ============================================
cat("\nSaving overall analysis summary...\n")

analysis_summary <- data.frame(
  Analysis = c(
    "Random Walk - Mean Final Position",
    "Random Walk - p-value (vs 0)",
    "Random Walk - Number of Simulations",
    "Exponential Growth - Estimated Rate",
    "Exponential Growth - Model R²",
    "Correlation - Pearson r",
    "Correlation - Regression R²"
  ),
  Value = c(
    test_results$mean_estimate,
    test_results$p_value,
    length(unique(random_walk_data$simulation)),
    model_results$growth_rate,
    model_results$r_squared,
    cor_results$pearson_cor,
    cor_results$r_squared
  )
)

analysis_summary$Value <- round(analysis_summary$Value, 4)
write.csv(analysis_summary, 
          "data/processed/analysis_summary.csv", 
          row.names = FALSE)
cat("  ✓ Summary saved to data/processed/analysis_summary.csv\n")

cat("\n========================================\n")
cat("  Data processing complete!\n")
cat("========================================\n")
cat("\nProcessed files created:\n")
cat("  - data/processed/walk_stats_by_simulation.csv\n")
cat("  - data/processed/walk_stats_by_step.csv\n")
cat("  - data/processed/exponential_growth_fitted.csv\n")
cat("  - data/processed/correlation_analysis.csv\n")
cat("  - data/processed/analysis_summary.csv\n")
cat("\nTables created:\n")
cat("  - results/tables/random_walk_summary.csv\n")
cat("  - results/tables/hypothesis_test_results.csv\n")
cat("  - results/tables/exponential_model_parameters.csv\n")
cat("  - results/tables/correlation_statistics.csv\n")
