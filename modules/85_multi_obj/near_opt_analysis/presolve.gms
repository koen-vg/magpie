*** |  (C) 2025 Koen van Greevenbroek
*** |  Contact: koenvg@stanford.edu

*' Prepare variables and constraints for solve

* Set baseline cost if not already set and multi-objective mode is active
if(pm_multi_obj_mode = 1 and p85_cost_baseline = 0,
  display "WARNING: Multi-objective mode is active but baseline cost is not set.";
  display "Run model once in cost minimization mode to establish baseline.";
);