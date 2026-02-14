# table_functions.R
# Modular functions for generating summary tables

#' Create formatted summary statistics table
#' 
#' @param stats List with statistics
#' @return Data frame formatted as table
create_summary_table <- function(stats) {
  by_sim <- stats$by_simulation
  
  summary_stats <- data.frame(
    Statistic = c("Mean", "Median", "SD", "Min", "Max", "Range"),
    `Final Position` = c(
      mean(by_sim$final_position),
      median(by_sim$final_position),
      sd(by_sim$final_position),
      min(by_sim$final_position),
      max(by_sim$final_position),
      max(by_sim$final_position) - min(by_sim$final_position)
    ),
    `Max Position` = c(
      mean(by_sim$max_position),
      median(by_sim$max_position),
      sd(by_sim$max_position),
      min(by_sim$max_position),
      max(by_sim$max_position),
      max(by_sim$max_position) - min(by_sim$max_position)
    ),
    `Min Position` = c(
      mean(by_sim$min_position),
      median(by_sim$min_position),
      sd(by_sim$min_position),
      min(by_sim$min_position),
      max(by_sim$min_position),
      max(by_sim$min_position) - min(by_sim$min_position)
    )
  )
  
  # Round to 2 decimal places
  summary_stats[, -1] <- round(summary_stats[, -1], 2)
  
  return(summary_stats)
}

#' Create model comparison table
#' 
#' @param model_results List with model fitting results
#' @return Data frame with model parameters
create_model_table <- function(model_results) {
  data.frame(
    Parameter = c(
      "Growth Rate (estimated)",
      "Growth Rate (true)",
      "Initial Value",
      "R-squared",
      "RMSE"
    ),
    Value = c(
      model_results$growth_rate,
      0.05,  # True value used in simulation
      model_results$initial_value,
      model_results$r_squared,
      sqrt(mean((model_results$data_with_predictions$observed_value - 
                   model_results$data_with_predictions$predicted_value)^2))
    )
  ) %>%
    mutate(Value = round(Value, 4))
}

#' Create correlation analysis table
#' 
#' @param cor_results List with correlation analysis results
#' @return Data frame with correlation statistics
create_correlation_table <- function(cor_results) {
  data.frame(
    Measure = c(
      "Pearson Correlation",
      "Spearman Correlation",
      "Correlation p-value",
      "Regression Slope",
      "Regression Intercept",
      "R-squared",
      "Regression p-value"
    ),
    Value = c(
      cor_results$pearson_cor,
      cor_results$spearman_cor,
      cor_results$cor_p_value,
      cor_results$slope,
      cor_results$intercept,
      cor_results$r_squared,
      cor_results$regression_p_value
    ),
    Interpretation = c(
      ifelse(abs(cor_results$pearson_cor) > 0.7, "Strong", 
             ifelse(abs(cor_results$pearson_cor) > 0.4, "Moderate", "Weak")),
      ifelse(abs(cor_results$spearman_cor) > 0.7, "Strong", 
             ifelse(abs(cor_results$spearman_cor) > 0.4, "Moderate", "Weak")),
      ifelse(cor_results$cor_p_value < 0.001, "p < 0.001",
             ifelse(cor_results$cor_p_value < 0.05, "p < 0.05", "Not significant")),
      "-",
      "-",
      sprintf("%.1f%% variance explained", cor_results$r_squared * 100),
      ifelse(cor_results$regression_p_value < 0.001, "p < 0.001",
             ifelse(cor_results$regression_p_value < 0.05, "p < 0.05", "Not significant"))
    )
  ) %>%
    mutate(Value = round(Value, 4))
}

#' Create hypothesis test results table
#' 
#' @param test_results List with test results
#' @return Data frame with test statistics
create_test_table <- function(test_results) {
  ci <- test_results$confidence_interval
  
  data.frame(
    Test = c(
      "One-sample t-test",
      "Mean estimate",
      "95% CI Lower",
      "95% CI Upper",
      "t-statistic",
      "p-value",
      "Shapiro-Wilk normality test",
      "Conclusion"
    ),
    Result = c(
      "Final positions vs. 0",
      round(test_results$mean_estimate, 4),
      round(ci[1], 4),
      round(ci[2], 4),
      round(test_results$t_statistic, 4),
      ifelse(test_results$p_value < 0.001, "< 0.001", 
             round(test_results$p_value, 4)),
      ifelse(test_results$normality_p_value < 0.05, 
             "Non-normal (p < 0.05)", "Normal (p >= 0.05)"),
      ifelse(test_results$p_value < 0.05,
             "Final positions significantly differ from 0",
             "Final positions not significantly different from 0")
    )
  )
}

#' Save table to CSV
#' 
#' @param table Data frame to save
#' @param filename Character. Name of output file
#' @param output_dir Character. Output directory path
save_table <- function(table, filename, output_dir = "results/tables") {
  if (!dir.exists(output_dir)) {
    dir.create(output_dir, recursive = TRUE)
  }
  
  filepath <- file.path(output_dir, filename)
  write.csv(table, filepath, row.names = FALSE)
  
  message(sprintf("Table saved to: %s", filepath))
}
