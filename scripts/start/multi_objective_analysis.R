# |  (C) 2025 Koen van Greevenbroek
# |  Contact: koenvg@stanford.edu

##########################################################
#### Multi-Objective Near-Optimal Analysis Script ####
##########################################################

# This script implements multi-objective analysis to map the near-optimal space
# of MAgPIE across three key dimensions: total land use, bioenergy production, 
# and net CO2 emissions.

# Load required packages
library(magpie4)

# Load start_run(cfg) function which is needed to start MAgPIE runs
source("scripts/start_functions.R")

# Get current timestamp for output directory naming
timestamp <- format(Sys.time(), "%Y-%m-%d_%H.%M.%S")

# Load fast configuration optimized for multi-objective analysis
source("config/multi_objective_fast.cfg")

# Set up multi-objective module
cfg$gms$multi_obj <- "near_opt_analysis"

# Set up output directory
cfg$results_folder <- paste0("output/", timestamp, "_multi_obj")
cfg$output <- c("output", "rds_report")

# Run baseline cost minimization first to establish cost baseline
message("=== Phase 1: Running baseline cost minimization ===")
cfg_baseline <- cfg
cfg_baseline$results_folder <- paste0(cfg$results_folder, "_baseline")

# Ensure multi-objective mode is off for baseline
cfg_baseline$gms$c85_multi_obj_mode <- 0
cfg_baseline$gms$c85_weight_land <- 0
cfg_baseline$gms$c85_weight_bioenergy <- 0
cfg_baseline$gms$c85_weight_co2 <- 0

message("Running baseline optimization...")
start_run(cfg_baseline, codeCheck = TRUE)

# Define weight combinations for multi-objective analysis
# These represent different priorities:
# 1. Land conservation focused (high land weight)
# 2. Production maximization (negative bioenergy weight) 
# 3. Climate focused (high CO2 weight)
# 4. Balanced approaches (mixed weights)

weight_combinations <- list(
  # Pure objectives
  list(land = 1.0, bioenergy = 0.0, co2 = 0.0, name = "land_conservation"),
  list(land = 0.0, bioenergy = -1.0, co2 = 0.0, name = "production_max"),
  list(land = 0.0, bioenergy = 0.0, co2 = 1.0, name = "climate_focused"),
  
  # Balanced combinations
  list(land = 0.5, bioenergy = -0.3, co2 = 0.8, name = "balanced_env"),
  list(land = 0.3, bioenergy = -0.7, co2 = 0.4, name = "balanced_prod"),
  list(land = 0.7, bioenergy = -0.2, co2 = 0.6, name = "land_climate"),
  
  # Trade-off exploration
  list(land = 0.8, bioenergy = -0.1, co2 = 0.3, name = "land_priority"),
  list(land = 0.2, bioenergy = -0.8, co2 = 0.1, name = "prod_priority"),
  list(land = 0.2, bioenergy = -0.1, co2 = 0.8, name = "climate_priority")
)

# Cost tolerance levels (allows solutions within X% of optimal cost)
cost_tolerances <- c(1.05, 1.10, 1.15, 1.20)  # 5%, 10%, 15%, 20% cost increase

message("=== Phase 2: Multi-objective analysis ===")
message(paste("Will run", length(weight_combinations) * length(cost_tolerances), "scenarios"))

# Storage for results
results_summary <- data.frame()

for (tolerance in cost_tolerances) {
  message(paste("--- Cost tolerance:", round((tolerance - 1) * 100, 1), "% ---"))
  
  for (i in seq_along(weight_combinations)) {
    weights <- weight_combinations[[i]]
    scenario_name <- paste0(weights$name, "_tol", round((tolerance - 1) * 100))
    
    message(paste("Running scenario:", scenario_name))
    
    # Configure for multi-objective run
    cfg_multi <- cfg
    cfg_multi$results_folder <- paste0(cfg$results_folder, "_", scenario_name)
    cfg_multi$title <- paste("Multi-objective analysis:", scenario_name)
    
    # Set multi-objective parameters
    cfg_multi$gms$c85_multi_obj_mode <- 1
    cfg_multi$gms$c85_cost_tolerance <- tolerance
    cfg_multi$gms$c85_weight_land <- weights$land
    cfg_multi$gms$c85_weight_bioenergy <- weights$bioenergy
    cfg_multi$gms$c85_weight_co2 <- weights$co2
    
    # Run the scenario
    tryCatch({
      start_run(cfg_multi, codeCheck = FALSE)
      
      # Record successful run
      results_summary <- rbind(results_summary, data.frame(
        scenario = scenario_name,
        tolerance = tolerance,
        weight_land = weights$land,
        weight_bioenergy = weights$bioenergy,
        weight_co2 = weights$co2,
        status = "completed",
        stringsAsFactors = FALSE
      ))
      
    }, error = function(e) {
      message(paste("Error in scenario", scenario_name, ":", e$message))
      results_summary <<- rbind(results_summary, data.frame(
        scenario = scenario_name,
        tolerance = tolerance,
        weight_land = weights$land,
        weight_bioenergy = weights$bioenergy,
        weight_co2 = weights$co2,
        status = paste("failed:", e$message),
        stringsAsFactors = FALSE
      ))
    })
  }
}

message("=== Analysis Complete ===")
message(paste("Results saved to:", cfg$results_folder))
message("Summary:")
print(table(results_summary$status))

# Save results summary
write.csv(results_summary, 
          file = paste0(cfg$results_folder, "_results_summary.csv"), 
          row.names = FALSE)

message("Multi-objective analysis completed!")
message("Next steps:")
message("1. Check individual run outputs in their respective folders")  
message("2. Use magpie4 package to analyze and compare results")
message("3. Create visualizations of the Pareto frontier")
