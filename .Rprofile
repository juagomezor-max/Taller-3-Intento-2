# .Rprofile
# Project configuration file loaded automatically when R starts in this directory

# Print welcome message
cat("\n")
cat("========================================\n")
cat("  Scientific Simulation Project\n")
cat("  Taller 3 GPICA\n")
cat("========================================\n\n")

# Check if renv is activated
if (requireNamespace("renv", quietly = TRUE)) {
  cat("✓ renv package management active\n")
} else {
  cat("! Warning: renv not found. Install with: install.packages('renv')\n")
}

# Set options
options(
  repos = c(CRAN = "https://cloud.r-project.org"),
  scipen = 10,  # Reduce scientific notation
  digits = 4    # Display 4 decimal places by default
)

# Set working directory message
cat(sprintf("Working directory: %s\n", getwd()))
cat("\n")
cat("Quick start:\n")
cat("  - Run full pipeline: system('./runall.ps1')\n")
cat("  - Generate data: source('scripts/01_generate_data.R')\n")
cat("  - Analyze data: source('scripts/02_process_data.R')\n")
cat("  - Create plots: source('scripts/03_visualize_results.R')\n")
cat("\n")
