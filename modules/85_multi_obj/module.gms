*** |  (C) 2025 Koen van Greevenbroek
*** |  Contact: koenvg@stanford.edu

*' @title Multi-objective Optimization
*'
*' @description This module implements multi-objective optimization capabilities
*' to explore the near-optimal space of the MAgPIE model across multiple dimensions.
*' It allows mapping trade-offs between total land use, bioenergy supply, 
*' and net CO2 emissions while constraining total system costs within acceptable bounds.
*'
*' The module works by:
*' 1. Converting the original cost minimization objective into a constraint
*' 2. Defining aggregate variables for the three dimensions of interest
*' 3. Solving the model multiple times with different weighted combinations of these objectives
*' 4. Collecting solutions to map the Pareto frontier of near-optimal solutions
*'
*' @authors Koen van Greevenbroek

*###################### R SECTION START (MODULETYPES) ##########################
$Ifi "%multi_obj%" == "near_opt_analysis" $include "./modules/85_multi_obj/near_opt_analysis/realization.gms"
*###################### R SECTION END (MODULETYPES) ############################

