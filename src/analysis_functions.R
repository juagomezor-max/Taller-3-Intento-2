# analysis_functions.R
# Modular functions for data analysis

#' Calculate summary statistics for random walk simulations
#' 
#' @param data Data frame with simulation results
#' @return Data frame with summary statistics
calculate_walk_statistics <- function(data) {
  library(dplyr)
  
  # Statistics by simulation
  sim_stats <- data %>%
    group_by(simulation) %>%
    summarise(
      final_position = last(position),
      max_position = max(position),
      min_position = min(position),
      range = max_position - min_position,
      mean_position = mean(position),
      sd_position = sd(position)
    )
  
  # Overall statistics
  overall_stats <- data %>%
    group_by(step) %>%
    summarise(
      mean_position = mean(position),
      sd_position = sd(position),
      median_position = median(position),
      q25 = quantile(position, 0.25),
      q75 = quantile(position, 0.75)
    )
  
  list(
    by_simulation = sim_stats,
    by_step = overall_stats
  )
}

#' Fit exponential model to data
#' 
#' @param data Data frame with time and observed_value columns
#' @return List with model fit and parameters
fit_exponential_model <- function(data) {
  # Log-transform for linear regression
  log_values <- log(data$observed_value)
  
  # Fit linear model
  model <- lm(log_values ~ time, data = data)
  
  # Extract parameters
  intercept <- coef(model)[1]
  growth_rate <- coef(model)[2]
  
  # Calculate R-squared
  r_squared <- summary(model)$r.squared
  
  # Predicted values
  data$predicted_value <- exp(predict(model, newdata = data))
  
  list(
    model = model,
    growth_rate = growth_rate,
    initial_value = exp(intercept),
    r_squared = r_squared,
    data_with_predictions = data
  )
}

#' Calculate correlation and regression statistics
#' 
#' @param data Data frame with x and y columns
#' @return List with correlation and regression results
analyze_correlation <- function(data) {
  # Correlation
  cor_pearson <- cor(data$x, data$y, method = "pearson")
  cor_spearman <- cor(data$x, data$y, method = "spearman")
  
  # Correlation test
  cor_test <- cor.test(data$x, data$y)
  
  # Linear regression
  model <- lm(y ~ x, data = data)
  
  # Extract statistics
  slope <- coef(model)[2]
  intercept <- coef(model)[1]
  r_squared <- summary(model)$r.squared
  p_value <- summary(model)$coefficients[2, 4]
  
  # Add predictions
  data$predicted <- predict(model)
  data$residuals <- residuals(model)
  
  list(
    pearson_cor = cor_pearson,
    spearman_cor = cor_spearman,
    cor_p_value = cor_test$p.value,
    slope = slope,
    intercept = intercept,
    r_squared = r_squared,
    regression_p_value = p_value,
    data_with_fit = data
  )
}

#' Perform hypothesis test on simulation results
#' 
#' @param stats_by_sim Data frame with simulation statistics
#' @return List with test results
test_final_positions <- function(stats_by_sim) {
  # Test if mean final position is significantly different from 0
  t_test <- t.test(stats_by_sim$final_position, mu = 0)
  
  # Shapiro-Wilk test for normality
  shapiro_test <- shapiro.test(stats_by_sim$final_position)
  
  list(
    t_statistic = t_test$statistic,
    p_value = t_test$p.value,
    confidence_interval = t_test$conf.int,
    mean_estimate = t_test$estimate,
    normality_p_value = shapiro_test$p.value
  )
}
