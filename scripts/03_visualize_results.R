# 03_visualize_results.R
# Script to generate visualizations from processed data
# This script creates publication-quality figures

# Load required libraries
suppressPackageStartupMessages({
  library(ggplot2)
  library(dplyr)
})

# Source visualization functions
source("src/visualization_functions.R")

cat("========================================\n")
cat("  Visualization Script\n")
cat("========================================\n\n")

# Create output directory if it doesn't exist
if (!dir.exists("results/figures")) {
  dir.create("results/figures", recursive = TRUE)
}

# Set figure parameters
FIGURE_WIDTH <- 10
FIGURE_HEIGHT <- 6
FIGURE_DPI <- 300

# ============================================
# 1. RANDOM WALK VISUALIZATIONS
# ============================================
cat("[1/5] Creating random walk visualizations...\n")

# Load data
random_walk_data <- read.csv("data/raw/random_walk_data.csv")
walk_stats <- read.csv("data/processed/walk_stats_by_simulation.csv")
walk_stats_by_step <- read.csv("data/processed/walk_stats_by_step.csv")

# Plot individual simulations
cat("  Creating: random_walk_trajectories.png\n")
p1 <- plot_random_walks(random_walk_data, highlight_sims = c(1, 10, 25))
ggsave("results/figures/random_walk_trajectories.png", 
       plot = p1, 
       width = FIGURE_WIDTH, 
       height = FIGURE_HEIGHT, 
       dpi = FIGURE_DPI)

# Plot aggregate statistics
cat("  Creating: random_walk_statistics.png\n")
p2 <- plot_aggregate_statistics(walk_stats_by_step)
ggsave("results/figures/random_walk_statistics.png", 
       plot = p2, 
       width = FIGURE_WIDTH, 
       height = FIGURE_HEIGHT, 
       dpi = FIGURE_DPI)

# Plot distribution of final positions
cat("  Creating: final_positions_distribution.png\n")
p3 <- plot_final_positions(walk_stats)
ggsave("results/figures/final_positions_distribution.png", 
       plot = p3, 
       width = FIGURE_WIDTH, 
       height = FIGURE_HEIGHT, 
       dpi = FIGURE_DPI)

cat("  ✓ Random walk visualizations complete\n")

# ============================================
# 2. EXPONENTIAL GROWTH VISUALIZATION
# ============================================
cat("\n[2/5] Creating exponential growth visualization...\n")

# Load data
exp_data <- read.csv("data/processed/exponential_growth_fitted.csv")
model_params <- read.csv("results/tables/exponential_model_parameters.csv")
r_squared <- model_params$Value[model_params$Parameter == "R-squared"]

cat("  Creating: exponential_growth_fit.png\n")
p4 <- plot_exponential_fit(exp_data, r_squared)
ggsave("results/figures/exponential_growth_fit.png", 
       plot = p4, 
       width = FIGURE_WIDTH, 
       height = FIGURE_HEIGHT, 
       dpi = FIGURE_DPI)

cat("  ✓ Exponential growth visualization complete\n")

# ============================================
# 3. CORRELATION VISUALIZATION
# ============================================
cat("\n[3/5] Creating correlation visualization...\n")

# Load data
cor_data <- read.csv("data/processed/correlation_analysis.csv")
cor_stats <- read.csv("results/tables/correlation_statistics.csv")
pearson_cor <- cor_stats$Value[cor_stats$Measure == "Pearson Correlation"]
r_squared_cor <- cor_stats$Value[cor_stats$Measure == "R-squared"]

cat("  Creating: correlation_analysis.png\n")
p5 <- plot_correlation(cor_data, pearson_cor, r_squared_cor)
ggsave("results/figures/correlation_analysis.png", 
       plot = p5, 
       width = FIGURE_WIDTH, 
       height = FIGURE_HEIGHT, 
       dpi = FIGURE_DPI)

cat("  ✓ Correlation visualization complete\n")

# ============================================
# 4. CREATE COMPOSITE FIGURE
# ============================================
cat("\n[4/5] Creating composite figure...\n")

# Install patchwork if not available (for combining plots)
if (!require("patchwork", quietly = TRUE)) {
  cat("  Note: patchwork package not available, skipping composite figure\n")
} else {
  library(patchwork)
  
  cat("  Creating: composite_results.png\n")
  composite <- (p1 + p2) / (p4 + p5)
  composite <- composite + 
    plot_annotation(
      title = "Comprehensive Simulation Results",
      theme = theme(plot.title = element_text(size = 16, face = "bold"))
    )
  
  ggsave("results/figures/composite_results.png", 
         plot = composite, 
         width = 14, 
         height = 10, 
         dpi = FIGURE_DPI)
  
  cat("  ✓ Composite figure complete\n")
}

# ============================================
# 5. GENERATE FIGURE INVENTORY
# ============================================
cat("\n[5/5] Creating figure inventory...\n")

figure_inventory <- data.frame(
  Figure = c(
    "random_walk_trajectories.png",
    "random_walk_statistics.png",
    "final_positions_distribution.png",
    "exponential_growth_fit.png",
    "correlation_analysis.png"
  ),
  Description = c(
    "Individual random walk trajectories with highlighted samples",
    "Aggregate statistics: median, mean, and interquartile range over time",
    "Distribution of final positions from all simulations",
    "Exponential growth model with observed and fitted values",
    "Scatter plot with correlation and regression analysis"
  ),
  Width = FIGURE_WIDTH,
  Height = FIGURE_HEIGHT,
  DPI = FIGURE_DPI
)

write.csv(figure_inventory, 
          "results/figures/figure_inventory.csv", 
          row.names = FALSE)

cat("  ✓ Figure inventory saved\n")

cat("\n========================================\n")
cat("  Visualization complete!\n")
cat("========================================\n")
cat("\nFigures created in results/figures/:\n")
for (fig in figure_inventory$Figure) {
  cat(sprintf("  - %s\n", fig))
}
cat("\nAll figures saved at:\n")
cat(sprintf("  Resolution: %.0f x %.0f pixels at %d DPI\n", 
            FIGURE_WIDTH * FIGURE_DPI / 2.54, 
            FIGURE_HEIGHT * FIGURE_DPI / 2.54, 
            FIGURE_DPI))
