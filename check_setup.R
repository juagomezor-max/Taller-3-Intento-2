# check_setup.R
# Script to verify project setup and dependencies

cat("========================================\n")
cat("  Project Setup Verification\n")
cat("========================================\n\n")

# Check R version
cat("[1] Checking R version...\n")
r_version <- R.version.string
cat(sprintf("  ✓ %s\n", r_version))

# Check required packages
cat("\n[2] Checking required packages...\n")
required_packages <- c("ggplot2", "dplyr", "tidyr", "readr")
optional_packages <- c("patchwork")

all_installed <- TRUE

for (pkg in required_packages) {
  if (requireNamespace(pkg, quietly = TRUE)) {
    version <- packageVersion(pkg)
    cat(sprintf("  ✓ %s (v%s)\n", pkg, version))
  } else {
    cat(sprintf("  ✗ %s - NOT INSTALLED (required)\n", pkg))
    all_installed <- FALSE
  }
}

for (pkg in optional_packages) {
  if (requireNamespace(pkg, quietly = TRUE)) {
    version <- packageVersion(pkg)
    cat(sprintf("  ✓ %s (v%s) - optional\n", pkg, version))
  } else {
    cat(sprintf("  ○ %s - not installed (optional)\n", pkg))
  }
}

# Check directory structure
cat("\n[3] Checking directory structure...\n")
required_dirs <- c("data/raw", "data/processed", "src", "scripts", 
                   "results/figures", "results/tables")

for (dir in required_dirs) {
  if (dir.exists(dir)) {
    cat(sprintf("  ✓ %s/\n", dir))
  } else {
    cat(sprintf("  ✗ %s/ - MISSING\n", dir))
    all_installed <- FALSE
  }
}

# Check source files
cat("\n[4] Checking source files...\n")
source_files <- c(
  "src/simulation_functions.R",
  "src/analysis_functions.R",
  "src/visualization_functions.R",
  "src/table_functions.R"
)

for (file in source_files) {
  if (file.exists(file)) {
    cat(sprintf("  ✓ %s\n", file))
  } else {
    cat(sprintf("  ✗ %s - MISSING\n", file))
    all_installed <- FALSE
  }
}

# Check script files
cat("\n[5] Checking execution scripts...\n")
script_files <- c(
  "scripts/01_generate_data.R",
  "scripts/02_process_data.R",
  "scripts/03_visualize_results.R"
)

for (file in script_files) {
  if (file.exists(file)) {
    cat(sprintf("  ✓ %s\n", file))
  } else {
    cat(sprintf("  ✗ %s - MISSING\n", file))
    all_installed <- FALSE
  }
}

# Check configuration files
cat("\n[6] Checking configuration files...\n")
config_files <- c("README.md", "renv.lock", "runall.ps1", ".gitignore")

for (file in config_files) {
  if (file.exists(file)) {
    cat(sprintf("  ✓ %s\n", file))
  } else {
    cat(sprintf("  ✗ %s - MISSING\n", file))
    all_installed <- FALSE
  }
}

# Test loading functions
cat("\n[7] Testing function loading...\n")
tryCatch({
  source("src/simulation_functions.R")
  source("src/analysis_functions.R")
  source("src/visualization_functions.R")
  source("src/table_functions.R")
  cat("  ✓ All functions loaded successfully\n")
}, error = function(e) {
  cat(sprintf("  ✗ Error loading functions: %s\n", e$message))
  all_installed <- FALSE
})

# Final summary
cat("\n========================================\n")
if (all_installed) {
  cat("  ✓ Setup verification PASSED\n")
  cat("========================================\n\n")
  cat("Your project is ready to use!\n")
  cat("Run the pipeline with: ./runall.ps1\n\n")
} else {
  cat("  ✗ Setup verification FAILED\n")
  cat("========================================\n\n")
  cat("Please install missing packages with:\n")
  cat("  install.packages(c('ggplot2', 'dplyr', 'tidyr', 'readr'))\n\n")
  cat("Or use renv to restore dependencies:\n")
  cat("  renv::restore()\n\n")
}
