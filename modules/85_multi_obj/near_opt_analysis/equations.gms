*** |  (C) 2025 Koen van Greevenbroek
*** |  Contact: koenvg@stanford.edu

*' @equations

*' Total land use is calculated as the sum of all land types across all grid cells.
*' This provides a measure of total human land footprint.

q85_total_land ..
 vm_total_land =e= sum((j2,land), vm_land(j2,land));

*' Total bioenergy supply aggregates bioenergy demand across all regions and commodities.
*' This measures the total bioenergy requirements being met by the system.
*' Bioenergy is measured in tonnes of dry matter equivalent per year.

q85_total_bioenergy ..
 vm_total_bioenergy =e= sum((i2,kall), vm_dem_bioen(i2,kall));

*' Total net CO2 emissions aggregate carbon emissions from all sources
*' including land use change, soil organic matter changes, and other activities.
*' Emissions are converted to CO2 equivalent (factor 44/12 for C to CO2 conversion).

q85_total_co2_net ..
 vm_total_co2_net =e= sum((i2,emis_oneoff), vm_emissions_reg(i2,emis_oneoff,"co2_c")) * 44/12;

*' The multi-objective function combines the three dimensions using linear weights.
*' Positive weights mean we want to minimize that dimension, negative weights maximize it.
*' For typical applications:
*' - Land use: positive weight (minimize land footprint)  
*' - Bioenergy: negative weight (maximize bioenergy supply)
*' - CO2: positive weight (minimize emissions)

q85_multi_obj ..
 vm_multi_obj =e= p85_weight_land * vm_total_land 
                + p85_weight_bioenergy * vm_total_bioenergy
                + p85_weight_co2 * vm_total_co2_net;

*' Cost constraint ensures solutions remain within the near-optimal space
*' by limiting total costs to a multiple of the baseline optimal cost.
*' This constraint is only active when multi-objective mode is enabled.

q85_cost_constraint$(pm_multi_obj_mode = 1) ..
 vm_cost_glo =l= p85_cost_baseline * p85_cost_tolerance;