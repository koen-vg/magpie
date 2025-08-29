*** |  (C) 2025 Koen van Greevenbroek
*** |  Contact: koenvg@stanford.edu

parameters
 p85_cost_baseline            Baseline cost for constraint calculation (mio. USD17MER per yr)
 p85_cost_tolerance           Cost tolerance factor for near-optimal space exploration (1)
 p85_weight_land              Weight for total land use objective (1)
 p85_weight_bioenergy         Weight for bioenergy supply objective (1)
 p85_weight_co2               Weight for CO2 emissions objective (1)
 pm_multi_obj_mode            Multi-objective optimization mode (0=off, 1=on) (1)
;

variables
 vm_total_land                Total land use across all types (mio. ha)
 vm_total_bioenergy           Total bioenergy supply (mio. tDM per yr)
 vm_total_co2_net             Total net CO2 emissions (mio. tCO2 per yr)
 vm_multi_obj                 Multi-objective function value (mixed units)
;


equations
 q85_total_land               Total land aggregation (mio. ha)
 q85_total_bioenergy          Total bioenergy aggregation (mio. tDM per yr)
 q85_total_co2_net            Total net CO2 emissions aggregation (mio. tCO2 per yr)
 q85_multi_obj                Multi-objective function definition (mixed units)
 q85_cost_constraint          Cost constraint for near-optimal analysis (mio. USD17MER per yr)
;

*#################### R SECTION START (OUTPUT DECLARATIONS) ####################
parameters
 ov_total_land(t,type)        Total land use across all types (mio. ha)
 ov_total_bioenergy(t,type)   Total bioenergy supply (mio. tDM per yr)
 ov_total_co2_net(t,type)     Total net CO2 emissions (mio. tCO2 per yr)
 ov_multi_obj(t,type)         Multi-objective function value (mixed units)
 oq85_total_land(t,type)      Total land aggregation (mio. ha)
 oq85_total_bioenergy(t,type) Total bioenergy aggregation (mio. tDM per yr)
 oq85_total_co2_net(t,type)   Total net CO2 emissions aggregation (mio. tCO2 per yr)
 oq85_multi_obj(t,type)       Multi-objective function definition (mixed units)
 oq85_cost_constraint(t,type) Cost constraint for near-optimal analysis (mio. USD17MER per yr)
;
*##################### R SECTION END (OUTPUT DECLARATIONS) #####################
