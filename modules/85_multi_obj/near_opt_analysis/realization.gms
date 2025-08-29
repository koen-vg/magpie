*** |  (C) 2025 Koen van Greevenbroek
*** |  Contact: koenvg@stanford.edu

*' @description This realization implements multi-objective optimization for 
*' near-optimal space exploration across three key dimensions:
*' total land use, biomass production, and net CO2 emissions.

*####################### R SECTION START (PHASES) ###############################
$Ifi "%phase%" == "sets" $include "./modules/85_multi_obj/near_opt_analysis/sets.gms"
$Ifi "%phase%" == "declarations" $include "./modules/85_multi_obj/near_opt_analysis/declarations.gms"
$Ifi "%phase%" == "input" $include "./modules/85_multi_obj/near_opt_analysis/input.gms"
$Ifi "%phase%" == "equations" $include "./modules/85_multi_obj/near_opt_analysis/equations.gms"
$Ifi "%phase%" == "preloop" $include "./modules/85_multi_obj/near_opt_analysis/preloop.gms"
$Ifi "%phase%" == "presolve" $include "./modules/85_multi_obj/near_opt_analysis/presolve.gms"
$Ifi "%phase%" == "postsolve" $include "./modules/85_multi_obj/near_opt_analysis/postsolve.gms"
*####################### R SECTION END (PHASES) ###############################
