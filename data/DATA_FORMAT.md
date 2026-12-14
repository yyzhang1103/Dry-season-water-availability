# Data format and sources

The 16 figure files in this directory contain the processed data needed to reproduce Figures 1–3 and S1–S13. To rerun the water availability and evaporation analyses, download the monthly CMIP6 fields described below. Both analyses write to `results/` and leave the supplied figure files unchanged.

All paths below are relative to the repository root. See the [README](../README.md) for MATLAB requirements and run instructions.

## Figure data

Each script in `figure/` loads the corresponding MAT file from `data/`. For example, `plot_figure_S12.m` reads `figureS12.mat`. Figures S1 and S9 also use `model_tran_use.mat`. File names are case-sensitive.

| MAT file | Contents |
| --- | --- |
| `figure1.mat` | Changes in annual and dry-season water availability |
| `figure2.mat` | Water flux changes, dominant drivers of drying and land area fractions |
| `figure3.mat` | Contributions of individual drivers to evaporation changes |
| `figureS1.mat` | Evapotranspiration closure across models |
| `figureS2.mat` | Site locations, observations and model estimates |
| `figureS3.mat` | Distributions of changes in annual water fluxes |
| `figureS4.mat` | Dry-season water availability by latitude and model |
| `figureS5.mat` | Spatial changes in dry-season water fluxes |
| `figureS6.mat` | Drivers of transpiration changes |
| `figureS7.mat` | Trends in dry-season water fluxes |
| `figureS8.mat` | Dry-season leaf area index (LAI) |
| `figureS9.mat` | Water flux time series for individual models |
| `figureS10.mat` | Dry-season precipitation, evapotranspiration and lake evaporation |
| `figureS11.mat` | Timing of the driest month |
| `figureS12.mat` | Water availability and flux changes for a fixed dry month |
| `figureS13.mat` | Model fit for evaporation and its components |

In Figure S2, `site_x` and `site_y` locate 137 sites on the map. The observation–model comparison uses 126 paired values in `obsTET` and `esmTET`. In Figure S12, the three columns of `mean245` and `mean585` represent changes in precipitation, transpiration and evaporation, in that order.

To inspect variable names, dimensions and data types in MATLAB, run `whos('-file','data/figureS12.mat')` from the repository root.

## Data sources

- [CMIP6 model output](https://www.wcrp-cmip.org/cmip-data-access/) is available through the Earth System Grid Federation (ESGF). The [file inventory](cmip6_files.csv) lists the experiment, model, variable, source grid and original filenames. A vertical bar separates files covering successive periods.
- The study also uses [FLUXNET2015 site observations](https://fluxnet.org/data/fluxnet2015-dataset/) and [GLASS LAI](https://glass.hku.hk/download.html) (version 6, MODIS, 0.01°, 2000–2024). The plotting scripts read the supplied MAT files directly. The two analysis scripts use CMIP6 fields.

## Monthly inputs for `calculate_Wd.m`

Use ensemble member `r1i1p1f1` for all eight models. The rows of `model_use` in `data/model_tran_use.mat` define the model order. Supply January 1980 through December 2014 for `historical` and January 2015 through December 2100 for both `ssp245` and `ssp585`. The script discards 1980 before calculating annual values.

| CMIP6 variable | Description | Input unit |
| --- | --- | --- |
| `pr` | Precipitation | kg m⁻² s⁻¹ |
| `tran` | Transpiration | kg m⁻² s⁻¹ |
| `evspsblsoi` | Soil evaporation (Es) | kg m⁻² s⁻¹ |
| `evspsblveg` | Canopy interception evaporation (Ei) | kg m⁻² s⁻¹ |
| `rsds`, `rsus` | Downward and upward surface shortwave radiation | W m⁻² |
| `rlds`, `rlus` | Downward and upward surface longwave radiation | W m⁻² |
| `tas` | Near-surface air temperature | K |
| `lai` | Leaf area index | m² m⁻² |
| `mrsos` | Surface soil moisture for the historical ocean mask when NetCDF land fields use zeros over the ocean | kg m⁻² |

Place the monthly files in `raw/` or select their parent directory when prompted. Use one of the following formats for each model and experiment.

### Native NetCDF files

Use one subdirectory per variable, for example `raw/tran/tran_Lmon_BCC-CSM2-MR_historical_r1i1p1f1_gn_185001-201412.nc`. Keep the original filenames and monthly date ranges. Files must cover the required months without gaps or overlaps.

The script reads one-dimensional `lon` and `lat` coordinates. In MATLAB, the first two dimensions are longitude and latitude, and the last is time. Any intermediate dimension must have length one. The script interpolates the fields bilinearly to 1° land grid cells.

### Pregridded MAT files

Place all ten analysis variables directly in the selected directory, one file per variable, model and experiment. For example, `raw/ssp245_CanESM5_pr.mat` must contain a variable named `pr`. Use the input units above and encode missing values as `NaN`. Pregridded inputs do not require `mrsos`.

- Dimension order is latitude × longitude × month.
- Latitude runs from 89.5° S to 89.5° N and longitude from 179.5° W to 179.5° E, at 1° intervals.
- Historical arrays have size 180 × 360 × 420. Each scenario array has size 180 × 360 × 1,032.

## Analysis outputs

### Dry-season water availability and dominant drivers

[calculate_Wd.m](../calculate_Wd.m) converts water fluxes to millimetres using a fixed 31-day month. For each grid cell and year, it subtracts transpiration, soil evaporation and interception evaporation from precipitation and selects the lowest monthly value (Wd). When several months share the minimum, the script averages the corresponding fields across those months.

The script writes 16 files named `results/<model>_<scenario>.mat`. Scenario codes `245` and `585` denote SSP2-4.5 and SSP5-8.5. Each `Wd` array has 120 rows (1981–2100) and 19,509 columns in the order given by `kland_1d` in `data/land_grid.mat`. This file also contains the 180 × 360 mask `flux_mask`. Missing or excluded values in `Wd` are stored as `NaN`.

The script compares reduced precipitation, increased transpiration and increased evaporation to identify the largest positive contribution to drying. It saves the inputs in `results/wd_inputs.mat` and the driver classes, area fractions and transition map in `results/drivers.mat`.

### Soil and interception evaporation

[attribute_Es_Ei.m](../attribute_Es_Ei.m) reads the 16 model–scenario files. Both analyses use 2015–2024 under SSP2-4.5 as the common reference for late-century changes (2081–2100) under each scenario.

In `results/Es_Ei.mat`, each row represents one model in the order given by `model_use`. Contributions are in millimetres.

| Variables | Columns in order |
| --- | --- |
| `Es_245`, `Es_585` | Net radiation, air temperature, precipitation, LAI |
| `Ei_245`, `Ei_585` | Precipitation, LAI |

The fitted coefficients are in `results/parameters.mat`. The contributions and map classes for Figure 3 are in `results/evaporation.mat`.
