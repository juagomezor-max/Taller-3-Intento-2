# 01_generate_data.R
# Script to generate simulated data for reproducible analysis
# This script sources modular functions and generates three datasets

# Load required libraries
suppressPackageStartupMessages({
  library(dplyr)
})

# Source simulation functions
source("src/simulation_functions.R")

cat("========================================\n")
cat("  Data Generation Script\n")
cat("========================================\n\n")

# Set parameters for reproducibility
SEED <- 42
N_SIMULATIONS <- 50
N_STEPS <- 100
N_SAMPLES <- 200

cat("[1/3] Generating random walk simulations...\n")
# Generate random walk data
random_walk_data <- generate_random_walk(
  n_steps = N_STEPS,
  n_simulations = N_SIMULATIONS,
  seed = SEED
)

# Save to raw data directory
output_file_1 <- "data/raw/random_walk_data.csv"
write.csv(random_walk_data, output_file_1, row.names = FALSE)
cat(sprintf("  ✓ Saved %d observations to %s\n", 
            nrow(random_walk_data), output_file_1))

cat("\n[2/3] Generating exponential growth data...\n")
# Generate exponential growth data
exp_growth_data <- simulate_exponential_growth(
  n_points = N_STEPS,
  growth_rate = 0.05,
  noise_sd = 0.1,
  seed = SEED
)

# Save to raw data directory
output_file_2 <- "data/raw/exponential_growth_data.csv"
write.csv(exp_growth_data, output_file_2, row.names = FALSE)
cat(sprintf("  ✓ Saved %d observations to %s\n", 
            nrow(exp_growth_data), output_file_2))

cat("\n[3/3] Generating correlated bivariate data...\n")
# Generate correlated data
correlated_data <- generate_correlated_data(
  n_samples = N_SAMPLES,
  means = c(0, 0),
  correlation = 0.7,
  seed = SEED
)

# Save to raw data directory
output_file_3 <- "data/raw/correlated_data.csv"
write.csv(correlated_data, output_file_3, row.names = FALSE)
cat(sprintf("  ✓ Saved %d observations to %s\n", 
            nrow(correlated_data), output_file_3))

# Save metadata
metadata <- data.frame(
  parameter = c("seed", "n_simulations", "n_steps", "n_samples", "growth_rate", "correlation"),
  value = c(SEED, N_SIMULATIONS, N_STEPS, N_SAMPLES, 0.05, 0.7),
  description = c(
    "Random seed for reproducibility",
    "Number of random walk simulations",
    "Number of steps per simulation",
    "Number of samples in correlated data",
    "Growth rate for exponential model",
    "Correlation coefficient for bivariate data"
  )
)

metadata_file <- "data/raw/metadata.csv"
write.csv(metadata, metadata_file, row.names = FALSE)
cat(sprintf("\n  ✓ Metadata saved to %s\n", metadata_file))

cat("\n========================================\n")
cat("  Data generation complete!\n")
cat("========================================\n")
