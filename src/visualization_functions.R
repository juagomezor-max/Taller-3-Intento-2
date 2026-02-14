# visualization_functions.R
# Modular functions for data visualization

#' Plot random walk simulations
#' 
#' @param data Data frame with random walk data
#' @param highlight_sims Integer vector. Simulations to highlight
#' @return ggplot object
plot_random_walks <- function(data, highlight_sims = c(1, 2, 3)) {
  library(ggplot2)
  
  # Create highlight indicator
  data$highlight <- ifelse(data$simulation %in% highlight_sims, "Highlighted", "Other")
  
  ggplot(data, aes(x = step, y = position, group = simulation)) +
    geom_line(data = subset(data, highlight == "Other"),
              alpha = 0.2, color = "gray50") +
    geom_line(data = subset(data, highlight == "Highlighted"),
              aes(color = as.factor(simulation)), 
              size = 1.2, alpha = 0.8) +
    geom_hline(yintercept = 0, linetype = "dashed", color = "black") +
    labs(
      title = "Random Walk Simulations",
      subtitle = paste(length(unique(data$simulation)), "independent simulations"),
      x = "Step",
      y = "Position",
      color = "Simulation"
    ) +
    theme_minimal() +
    theme(
      plot.title = element_text(face = "bold", size = 14),
      legend.position = "bottom"
    )
}

#' Plot aggregate statistics over time
#' 
#' @param stats_by_step Data frame with statistics by step
#' @return ggplot object
plot_aggregate_statistics <- function(stats_by_step) {
  library(ggplot2)
  
  ggplot(stats_by_step, aes(x = step)) +
    geom_ribbon(aes(ymin = q25, ymax = q75), 
                fill = "steelblue", alpha = 0.3) +
    geom_line(aes(y = median_position), 
              color = "steelblue", size = 1) +
    geom_line(aes(y = mean_position), 
              color = "darkred", size = 1, linetype = "dashed") +
    geom_hline(yintercept = 0, linetype = "dotted", color = "black") +
    labs(
      title = "Aggregate Random Walk Statistics",
      subtitle = "Median (solid), Mean (dashed), and IQR (shaded area)",
      x = "Step",
      y = "Position"
    ) +
    theme_minimal() +
    theme(plot.title = element_text(face = "bold", size = 14))
}

#' Plot exponential growth with model fit
#' 
#' @param data Data frame with observed and predicted values
#' @param r_squared Numeric. R-squared value
#' @return ggplot object
plot_exponential_fit <- function(data, r_squared) {
  library(ggplot2)
  
  ggplot(data, aes(x = time)) +
    geom_line(aes(y = true_value, color = "True"), 
              size = 1, linetype = "dashed") +
    geom_point(aes(y = observed_value, color = "Observed"), 
               alpha = 0.6, size = 2) +
    geom_line(aes(y = predicted_value, color = "Fitted"), 
              size = 1) +
    scale_color_manual(
      values = c("True" = "black", "Observed" = "steelblue", "Fitted" = "darkred"),
      breaks = c("True", "Observed", "Fitted")
    ) +
    labs(
      title = "Exponential Growth Model",
      subtitle = sprintf("R² = %.4f", r_squared),
      x = "Time",
      y = "Value",
      color = "Series"
    ) +
    theme_minimal() +
    theme(
      plot.title = element_text(face = "bold", size = 14),
      legend.position = "bottom"
    )
}

#' Plot correlation with regression line
#' 
#' @param data Data frame with x, y, and predicted values
#' @param cor_value Numeric. Correlation coefficient
#' @param r_squared Numeric. R-squared value
#' @return ggplot object
plot_correlation <- function(data, cor_value, r_squared) {
  library(ggplot2)
  
  ggplot(data, aes(x = x, y = y)) +
    geom_point(alpha = 0.6, size = 2.5, color = "steelblue") +
    geom_smooth(method = "lm", se = TRUE, color = "darkred", fill = "pink") +
    labs(
      title = "Correlation Analysis",
      subtitle = sprintf("r = %.3f, R² = %.3f", cor_value, r_squared),
      x = "Variable X",
      y = "Variable Y"
    ) +
    theme_minimal() +
    theme(plot.title = element_text(face = "bold", size = 14))
}

#' Plot distribution of final positions
#' 
#' @param stats_by_sim Data frame with simulation statistics
#' @return ggplot object
plot_final_positions <- function(stats_by_sim) {
  library(ggplot2)
  
  mean_final <- mean(stats_by_sim$final_position)
  
  ggplot(stats_by_sim, aes(x = final_position)) +
    geom_histogram(aes(y = after_stat(density)), 
                   bins = 20, fill = "steelblue", alpha = 0.7, color = "black") +
    geom_density(color = "darkred", size = 1) +
    geom_vline(xintercept = mean_final, 
               linetype = "dashed", color = "darkred", size = 1) +
    geom_vline(xintercept = 0, 
               linetype = "dotted", color = "black", size = 1) +
    labs(
      title = "Distribution of Final Positions",
      subtitle = sprintf("Mean = %.2f", mean_final),
      x = "Final Position",
      y = "Density"
    ) +
    theme_minimal() +
    theme(plot.title = element_text(face = "bold", size = 14))
}
