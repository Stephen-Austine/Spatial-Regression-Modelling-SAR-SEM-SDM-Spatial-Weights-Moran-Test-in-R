# Data

Large or externally sourced data files are not committed to this repository.

The Kenya notebooks need `Combined_Data.csv` (with `latitude` / `longitude`) and the GADM shapefile `gadm41_KEN_2.shp`; neither is included (GADM data can be downloaded from gadm.org). The meuse and New Zealand parts use data from the `sp` / `spData` packages. Some packages (`sf`, `spdep`, `spatialreg`) require system libraries (GDAL, GEOS, PROJ).
