# Spatial Regression Modelling in R: Spatial Weights, Moran's I, SAR / SEM / SDM and Structural Equation Models

> From raw coordinates to spatial weights matrices, spatial autocorrelation tests and spatial regression models (lag, error, Durbin) - plus structural equation modelling with lavaan.

**Language:** R / R Markdown  
**Author:** Stephen Austine  
**Type:** Spatial data analysis and modelling project

## Table of contents

- [Overview](#overview)
- [Key features](#key-features)
- [Results & figures](#results--figures)
- [Notebooks](#notebooks)
- [Repository structure](#repository-structure)
- [File guide](#file-guide)
- [Data](#data)
- [Requirements & setup](#requirements--setup)
- [How to reproduce](#how-to-reproduce)
- [Author](#author)
- [License](#license)

## Overview

A set of notebooks exploring spatial data analysis. They begin with a conceptual primer, then apply the full spatial-regression workflow: converting points to `sf` objects, defining neighbours, testing for spatial autocorrelation in OLS residuals, and fitting spatial models.

Two case studies are used: a data set of **Nairobi locations** joined to a Kenyan administrative boundary shapefile (GADM level 2), and the classic **meuse** heavy-metal data set (log lead vs cadmium, copper, zinc and distance to the river) together with **New Zealand regions** for the neighbour-structure demonstrations.

## Key features

- Neighbour definitions: Queen and Rook contiguity (`poly2nb`) and distance bands (`dnearneigh`).
- Moran's I on OLS residuals (`moran.test`) and Lagrange multiplier tests (`lm.LMtests`) to choose between lag and error models.
- Spatial lag model (`lagsarlm`), spatial error model (`errorsarlm`) and spatial Durbin model, compared with OLS.
- Structural equation models with `lavaan`, including a spatial-error SEM variant.
- Documented walk-through with an *Inference* paragraph after every step.

## Results & figures

> **About the figures.** All figures were produced by running the code in this repository (or are taken from the rendered HTML reports it contains).

### Median income across New Zealand regions

![Choropleth of median income by region (`spData::nz`)](images/nz_median_income_choropleth.png)

*Choropleth of median income by region (`spData::nz`).*

### Defining spatial neighbours

![Queen contiguity: regions sharing a border or a vertex](images/nz_queen_contiguity_neighbours.png)

*Queen contiguity: regions sharing a border or a vertex.*

![Rook contiguity: regions sharing an edge only](images/nz_rook_contiguity_neighbours.png)

*Rook contiguity: regions sharing an edge only.*

![Distance-based neighbours within 200 km](images/nz_distance_based_neighbours_200km.png)

*Distance-based neighbours within 200 km.*

## Notebooks

| Notebook | Focus |
|---|---|
| `Spatial_Data_Concepts_Primer.Rmd` | What spatial data is, components, storage, analysis, use cases. |
| `Spatial_Modelling_SEM_Meuse_and_New_Zealand_V1.Rmd` | Meuse regression, Moran test, spatial error model, lavaan SEM, NZ maps. |
| `Spatial_Modelling_SEM_Kenya_Nairobi.Rmd` | Compact analysis on Kenyan data (SAR, SEM, SDM). |
| `Spatial_Modelling_SEM_Kenya_Nairobi_Full_Documentation.Rmd` | Full documented analysis (about 1,500 lines) with inferences. |

## Repository structure

```text
Spatial-Regression-Modelling-SAR-SEM-SDM-Spatial-Weights-Moran-Test-in-R/
├── data/
│   └── README.md
├── images/
│   ├── nz_distance_based_neighbours_200km.png
│   ├── nz_median_income_choropleth.png
│   ├── nz_queen_contiguity_neighbours.png
│   └── nz_rook_contiguity_neighbours.png
├── notebooks/
│   ├── Spatial_Data_Concepts_Primer.Rmd
│   ├── Spatial_Modelling_SEM_Kenya_Nairobi.Rmd
│   ├── Spatial_Modelling_SEM_Kenya_Nairobi_Full_Documentation.Rmd
│   └── Spatial_Modelling_SEM_Meuse_and_New_Zealand_V1.Rmd
└── install_packages.R
```

## File guide

| File | Description |
|---|---|
| `notebooks/Spatial_Data_Concepts_Primer.Rmd` | Conceptual primer on spatial data. |
| `notebooks/Spatial_Modelling_SEM_Kenya_Nairobi.Rmd` | Kenya analysis (compact). |
| `notebooks/Spatial_Modelling_SEM_Kenya_Nairobi_Full_Documentation.Rmd` | Kenya analysis with full documentation. |
| `notebooks/Spatial_Modelling_SEM_Meuse_and_New_Zealand_V1.Rmd` | Meuse + New Zealand + lavaan SEM. |

## Data

The Kenya notebooks need `Combined_Data.csv` (with `latitude` / `longitude`) and the GADM shapefile `gadm41_KEN_2.shp`; neither is included (GADM data can be downloaded from gadm.org). The meuse and New Zealand parts use data from the `sp` / `spData` packages. Some packages (`sf`, `spdep`, `spatialreg`) require system libraries (GDAL, GEOS, PROJ).

## Requirements & setup

* R >= 4.2 (RStudio recommended) and, for the notebooks, `rmarkdown`/`knitr`
* CRAN packages used by this repository:

```r
source("install_packages.R")
```

The package list was detected automatically from the `library()` / `require()` calls in the code (`car, dplyr, ggplot2, lavaan, patchwork, sf, sp, spData, spatialreg, spdep, viridis`).

## How to reproduce

1. Clone the repository and open the folder in RStudio (or start R in the project root).
2. Install the packages with `source("install_packages.R")`.
3. Put any required data file in `data/` and update the `read.csv()` / `read_excel()` path near the top of the script or notebook (the original paths pointed to a local computer).
4. Run a script with `source("scripts/<file>.R")` or knit a notebook with `rmarkdown::render("<notebook>.Rmd")`.

## Author

Created and maintained by **Stephen Austine**.

## License

This project is released under the [MIT License](LICENSE) and is free to use, modify, and distribute subject to its terms. If you find it useful, please star this repository and reference it in your work.
