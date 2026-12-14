# Non-biological evaporation dominates future intensification of global dry-season water scarcity

This repository contains the MATLAB code and processed data for Figures 1–3 and Supplementary Figures S1–S13. It also includes scripts to calculate dry-season water availability (Wd) from monthly CMIP6 output, identify the dominant drivers of drying, and attribute changes in soil evaporation (Es) and canopy interception evaporation (Ei).

## Authors

Yangyang Zhang, Dashan Wang, Lan Wang-Erlandsson, Shao Wei, Lingna Wei, Man Gao, and Jianzhi Dong\*

\* Corresponding author.

## Requirements

All analyses were conducted in MATLAB R2024a. Figures S2 and S3 require Statistics and Machine Learning Toolbox.

## Repository structure

| Path | Contents |
| --- | --- |
| [code/calculate_Wd.m](code/calculate_Wd.m) | Monthly CMIP6 data processing, Wd calculation and identification of dominant drivers |
| [code/attribute_Es_Ei.m](code/attribute_Es_Ei.m) | Model fitting and attribution of changes in Es and Ei |
| [code/](code/) | Plotting scripts named `plot_figure_1.m` through `plot_figure_3.m` and `plot_figure_S1.m` through `plot_figure_S13.m` |
| [data/](data/) | Figure data, model list, land grid and [CMIP6 file inventory](data/cmip6_files.csv) |
| [data/DATA_FORMAT.md](data/DATA_FORMAT.md) | Data sources, filenames, variables, units and array dimensions |

## How to run

Download or clone the repository. In MATLAB, set the **Current Folder** to the repository root, which contains `code/` and `data/`. Run the commands below in the Command Window. Save any work first, as each script clears the workspace.

**To reproduce the figures**, go directly to step 3. The supplied MAT files are sufficient. **To repeat the analyses**, run steps 1 and 2 in order. The analyses write to `results/` and leave the supplied figure data unchanged.

### 1. Calculate Wd and identify the dominant drivers of drying

Obtain monthly fields for the eight models listed in `data/model_tran_use.mat` from the [CMIP6 archive](https://www.wcrp-cmip.org/cmip-data-access/). Use member `r1i1p1f1` for the historical experiment (1980–2014), SSP2-4.5 and SSP5-8.5 (2015–2100). The script excludes 1980 from the annual analysis.

Place the monthly NetCDF files or pregridded MAT files in `raw/` as described in [DATA_FORMAT.md](data/DATA_FORMAT.md). If `raw/` is absent, select the monthly data directory when prompted.

```matlab
addpath('code')
calculate_Wd
```

Keep the repository root as the Current Folder for both analysis scripts. The script converts water fluxes to millimetres using a fixed 31-day month. For each land cell and year, it identifies the month when precipitation minus total evapotranspiration is lowest. It averages the corresponding fields across tied months.

The script writes 16 model–scenario files to `results/`. In each file, `Wd` has 120 rows (1981–2100) and 19,509 land columns ordered by `kland_1d` in `data/land_grid.mat`. For example, `results/CanESM5_245.mat` contains the CanESM5 series for SSP2-4.5.

The largest positive contribution from reduced precipitation, increased transpiration or increased evaporation determines the dominant driver of drying. The driver classes, area fractions and transition map for Figure 2 are in `results/drivers.mat`.

### 2. Attribute changes in Es and Ei

```matlab
addpath('code')
attribute_Es_Ei
```

The script reads the 16 files from step 1, fits the two evaporation components jointly and applies logarithmic mean Divisia decomposition. It estimates changes in 2081–2100 under each scenario relative to 2015–2024 under SSP2-4.5.

In `results/Es_Ei.mat`, each row represents one model. Contributions are in millimetres. The suffixes `245` and `585` denote SSP2-4.5 and SSP5-8.5, respectively.

| Variables | Columns in order |
| --- | --- |
| `Es_245`, `Es_585` | Net radiation, air temperature, precipitation, leaf area index |
| `Ei_245`, `Ei_585` | Precipitation, leaf area index |

The fitted coefficients are in `results/parameters.mat`. The contributions and map classes for Figure 3 are in `results/evaporation.mat`.

### 3. Reproduce Figures 1–3 and S1–S13

Run any plotting script from the repository root using its path. For example, the following commands reproduce the three main figures and Supplementary Figure S1.

```matlab
run('code/plot_figure_1.m')
run('code/plot_figure_2.m')
run('code/plot_figure_3.m')
run('code/plot_figure_S1.m')
```

For another supplementary figure, replace `S1` with its identifier, such as `S12`. Each script loads its matching MAT file from `data/` and saves a 300 dpi PNG in `output/`. Figures S1 and S9 also use the model list.

With the supplied data, each figure should take a few minutes or less on a standard desktop computer. This estimate covers plotting only.

## Reference

Zhang, Y. Y., Wang, D. S., Wang-Erlandsson, L., Shao, W., Wei, L. N., Gao, M., & Dong, J. Z. (2026). *Non-biological evaporation dominates future intensification of global dry-season water scarcity*.
