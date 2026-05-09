# India Climate Visualization using Satellite Data (2020)

This repository contains the R workflow used to create a three-panel climate visualization of India using satellite-derived environmental data for 2020. The project combines remotely sensed temperature, vegetation, and rainfall datasets to explore spatial environmental patterns across the country.

The final visualization includes:

1. Summer Land Surface Temperature (LST) from MODIS
2. Summer vegetation greenness (NDVI) from MODIS
3. Monsoon rainfall totals from GPM IMERG

All satellite rasters were first extracted and preprocessed using Google Earth Engine (GEE), then imported into R for spatial processing, visualization, and final figure design.

---

## Project Motivation

I’ve always been fascinated by satellite imagery and the idea that environmental processes unfolding across entire countries can be observed from space. Heat, rainfall, vegetation, drought — things that feel local and disconnected on the ground suddenly become visible as part of a much larger environmental system.

This project explores how satellite-derived climate layers can be visualized side by side to better understand spatial environmental variation across India.

---

## Data Sources

### Satellite Data
- MODIS Land Surface Temperature (LST)
- MODIS NDVI
- GPM IMERG Rainfall

### Administrative Boundaries
- GADM India ADM2 boundaries

---

## Workflow

### Google Earth Engine
Satellite products were:
- filtered by season,
- aggregated over time,
- clipped to India,
- and exported as raster files.

### R Workflow
The raster files were then:
- loaded into R,
- aligned with India administrative boundaries,
- cropped and masked,
- converted into plotting data frames,
- and visualized using `ggplot2`.

The final output combines all three maps into a single three-panel figure.

---

## Software and Packages

### Google Earth Engine
Used for:
- satellite data access,
- temporal aggregation,
- raster preprocessing,
- and export.

### R Packages
- terra
- sf
- ggplot2
- viridis
- ggspatial
- patchwork

---

## Key Visualization Steps

- Coordinate system alignment
- Raster cropping and masking
- Raster-to-data-frame conversion
- Percentile-based colour scaling (2nd–98th percentile)
- Multi-panel map composition

---

## Output

The repository produces:
- Individual climate maps (PNG)
- Combined three-panel visualization
- Publication-quality high-resolution outputs

---

## Example Visualization Themes

The maps help visualize:
- summer heat intensity,
- ecological gradients,
- monsoon rainfall distribution,
- and environmental unevenness across India.

These workflows can also be extended to:
- climate vulnerability analysis,
- agriculture,
- poverty and development research,
- health outcomes,
- and environmental monitoring.

---

## Author

Moumita Ghorai
Research Analyst, Human Development Report Office (UNDP)
