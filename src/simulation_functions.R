# simulation_functions.R
# Modular functions for data simulation

#' Generate random walk data
#' 
#' @param n_steps Integer. Number of steps in the random walk
#' @param n_simulations Integer. Number of simulations to run
#' @param seed Integer. Random seed for reproducibility
#' @return Data frame with simulation results
generate_random_walk <- function(n_steps = 100, n_simulations = 50, seed = 42) {
  set.seed(seed)
  
  results <- data.frame()
  
  for (sim in 1:n_simulations) {
    position <- 0
    positions <- numeric(n_steps)
    
    for (step in 1:n_steps) {
      position <- position + rnorm(1, mean = 0, sd = 1)
      positions[step] <- position
    }
    
    sim_data <- data.frame(
      simulation = sim,
      step = 1:n_steps,
      position = positions
    )
    
    results <- rbind(results, sim_data)
  }
  
  return(results)
}

#' Simulate exponential growth with noise
#' 
#' @param n_points Integer. Number of data points
#' @param growth_rate Numeric. Growth rate parameter
#' @param noise_sd Numeric. Standard deviation of noise
#' @param seed Integer. Random seed for reproducibility
#' @return Data frame with time and values
simulate_exponential_growth <- function(n_points = 100, 
                                       growth_rate = 0.05, 
                                       noise_sd = 0.1,
                                       seed = 42) {
  set.seed(seed)
  
  time <- seq(0, 10, length.out = n_points)
  true_values <- exp(growth_rate * time)
  noise <- rnorm(n_points, mean = 0, sd = noise_sd * true_values)
  observed_values <- true_values + noise
  
  data.frame(
    time = time,
    true_value = true_values,
    observed_value = observed_values
  )
}

#' Generate multivariate normal data
#' 
#' @param n_samples Integer. Number of samples
#' @param means Numeric vector. Means for each variable
#' @param correlation Numeric. Correlation between variables
#' @param seed Integer. Random seed for reproducibility
#' @return Data frame with correlated variables
generate_correlated_data <- function(n_samples = 200, 
                                     means = c(0, 0), 
                                     correlation = 0.7,
                                     seed = 42) {
  set.seed(seed)
  
  # Create correlation matrix
  sigma <- matrix(c(1, correlation, correlation, 1), nrow = 2)
  
  # Generate data using Cholesky decomposition
  L <- chol(sigma)
  z <- matrix(rnorm(n_samples * 2), ncol = 2)
  data <- z %*% L
  
  # Add means
  data[, 1] <- data[, 1] + means[1]
  data[, 2] <- data[, 2] + means[2]
  
  data.frame(
    x = data[, 1],
    y = data[, 2]
  )
}
