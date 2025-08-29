*** |  (C) 2025 Koen van Greevenbroek
*** |  Contact: koenvg@stanford.edu

*' Default parameter values for multi-objective optimization

* Multi-objective mode is off by default
pm_multi_obj_mode = 0;

* Cost tolerance: allow up to 10% increase in costs for near-optimal solutions
p85_cost_tolerance = 1.1;

* Default weights for single-objective mode (original cost minimization)
p85_weight_land = 0;
p85_weight_bioenergy = 0; 
p85_weight_co2 = 0;

* Baseline cost will be set after first optimization run
p85_cost_baseline = 0;
