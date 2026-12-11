# Installs the CRAN packages used in this repository.
pkgs <- c("car", "dplyr", "ggplot2", "lavaan", "patchwork", "sf", "sp", "spData", "spatialreg", "spdep", "viridis")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) install.packages(missing)
