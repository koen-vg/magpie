*** |  (C) 2025 Koen van Greevenbroek
*** |  Contact: koenvg@stanford.edu

*' Store results and update baseline if needed

* Update baseline cost after first solve in cost minimization mode
if(pm_multi_obj_mode = 0 and p85_cost_baseline = 0,
  p85_cost_baseline = vm_cost_glo.l;
  display "Baseline cost established:", p85_cost_baseline;
);

* Display current solution values for the three dimensions
display "Current solution:";
display "Total land use:", vm_total_land.l;
display "Total bioenergy:", vm_total_bioenergy.l; 
display "Total CO2 net:", vm_total_co2_net.l;
display "Multi-obj value:", vm_multi_obj.l;
display "Total cost:", vm_cost_glo.l;

*#################### R SECTION START (OUTPUT DEFINITIONS) #####################
 ov_total_land(t,"marginal")        = vm_total_land.m;
 ov_total_bioenergy(t,"marginal")   = vm_total_bioenergy.m;
 ov_total_co2_net(t,"marginal")     = vm_total_co2_net.m;
 ov_multi_obj(t,"marginal")         = vm_multi_obj.m;
 oq85_total_land(t,"marginal")      = q85_total_land.m;
 oq85_total_bioenergy(t,"marginal") = q85_total_bioenergy.m;
 oq85_total_co2_net(t,"marginal")   = q85_total_co2_net.m;
 oq85_multi_obj(t,"marginal")       = q85_multi_obj.m;
 oq85_cost_constraint(t,"marginal") = q85_cost_constraint.m;
 ov_total_land(t,"level")           = vm_total_land.l;
 ov_total_bioenergy(t,"level")      = vm_total_bioenergy.l;
 ov_total_co2_net(t,"level")        = vm_total_co2_net.l;
 ov_multi_obj(t,"level")            = vm_multi_obj.l;
 oq85_total_land(t,"level")         = q85_total_land.l;
 oq85_total_bioenergy(t,"level")    = q85_total_bioenergy.l;
 oq85_total_co2_net(t,"level")      = q85_total_co2_net.l;
 oq85_multi_obj(t,"level")          = q85_multi_obj.l;
 oq85_cost_constraint(t,"level")    = q85_cost_constraint.l;
 ov_total_land(t,"upper")           = vm_total_land.up;
 ov_total_bioenergy(t,"upper")      = vm_total_bioenergy.up;
 ov_total_co2_net(t,"upper")        = vm_total_co2_net.up;
 ov_multi_obj(t,"upper")            = vm_multi_obj.up;
 oq85_total_land(t,"upper")         = q85_total_land.up;
 oq85_total_bioenergy(t,"upper")    = q85_total_bioenergy.up;
 oq85_total_co2_net(t,"upper")      = q85_total_co2_net.up;
 oq85_multi_obj(t,"upper")          = q85_multi_obj.up;
 oq85_cost_constraint(t,"upper")    = q85_cost_constraint.up;
 ov_total_land(t,"lower")           = vm_total_land.lo;
 ov_total_bioenergy(t,"lower")      = vm_total_bioenergy.lo;
 ov_total_co2_net(t,"lower")        = vm_total_co2_net.lo;
 ov_multi_obj(t,"lower")            = vm_multi_obj.lo;
 oq85_total_land(t,"lower")         = q85_total_land.lo;
 oq85_total_bioenergy(t,"lower")    = q85_total_bioenergy.lo;
 oq85_total_co2_net(t,"lower")      = q85_total_co2_net.lo;
 oq85_multi_obj(t,"lower")          = q85_multi_obj.lo;
 oq85_cost_constraint(t,"lower")    = q85_cost_constraint.lo;
*##################### R SECTION END (OUTPUT DEFINITIONS) ######################
