
###############################################################################
# Description:
# This script creates three climate maps for India using satellite-
# derived data: (1) average Land Surface Temperature (MODIS LST), 
# (2) average vegetation greenness (MODIS NDVI), and 
# (3) total monsoon rainfall (GPM IMERG) for the year 2020.
#
###############################################################################

# ============================================================
# 1. LOAD LIBRARIES
# ============================================================
library(terra)
library(sf)
library(ggplot2)
library(viridis)
library(ggspatial)
library(patchwork)


# ============================================================
# 2. LOAD LST RASTER AND INDIA BOUNDARY SHAPEFILE
# ============================================================

# LST GeoTIFF exported from GEE
lst <- rast("~/climatechange/data/India/sattelite/LST_SummerAvg_2020.tif")

# India administrative boundaries 
india <- st_read("~climatechange/data/India/boundaries/gadm41_IND_2.shp")

# coordinate systems match
india <- st_transform(india, crs = st_crs(lst))

# ============================================================
# 3. CLIP LST TO INDIA
# ============================================================
lst_india <- crop(lst, vect(india))
lst_india <- mask(lst_india, vect(india))

# Convert raster to dataframe
lst_df <- as.data.frame(lst_india, xy = TRUE)
colnames(lst_df) <- c("x", "y", "LST")

# Compute color scale
min_val <- quantile(lst_df$LST, probs = 0.02, na.rm = TRUE)
max_val <- quantile(lst_df$LST, probs = 0.98, na.rm = TRUE)

# ============================================================
# 4. PLOT INDIA-ONLY LST MAP
# ============================================================
p <- ggplot() +
  
  # LST raster
  geom_raster(data = lst_df, aes(x, y, fill = LST)) +
  
  # India boundaries
  geom_sf(data = india, fill = NA, color = "white", size = 0.5) +
  
  # Color scale
  viridis::scale_fill_viridis(
    name = "LST (°C)",
    option = "inferno",
    limits = c(min_val, max_val),
    oob = scales::squish
  ) +
  
  # Zoom to India extent only
  coord_sf(
    xlim = range(lst_df$x, na.rm = TRUE),
    ylim = range(lst_df$y, na.rm = TRUE),
    expand = FALSE
  ) +
  
  # Labels
  labs(
    title = "LST (Summer 2020)",
  ) +
  
  # North arrow + scale bar
  annotation_scale(location = "bl", width_hint = 0.25) +
  annotation_north_arrow(
    location = "bl",
    height = unit(0.7, "cm"),
    width = unit(0.7, "cm"),
    style = north_arrow_fancy_orienteering
  ) +
  

  theme_minimal(base_size = 14) +
  theme(
    legend.position = "right",
    panel.grid = element_blank(),
    plot.title = element_text(size = 18, face = "bold"),
    plot.subtitle = element_text(size = 13)
  )


print(p)

# ============================================================
# 5. SAVE 
# ============================================================
ggsave(
  filename = "India_LST_Summer2020.png",
  plot = p,
  width = 10,
  height = 11,
  dpi = 400,
  bg = "white"
)


# ============================================================
# 6. LOAD NDVI RASTER & INDIA SHAPEFILE
# ============================================================

ndvi <- rast("~climatechange/data/India/sattelite/NDVI_2020.tif")
india <- st_transform(india, crs = st_crs(ndvi))

# ============================================================
# 7. CLIP NDVI TO INDIA
# ============================================================
ndvi_india <- crop(ndvi, vect(india))
ndvi_india <- mask(ndvi_india, vect(india))

ndvi_df <- as.data.frame(ndvi_india, xy = TRUE)
colnames(ndvi_df) <- c("x", "y", "NDVI")
ndvi_df <- ndvi_df[!is.na(ndvi_df$NDVI), ]

min_val <- quantile(ndvi_df$NDVI, 0.02, na.rm = TRUE)
max_val <- quantile(ndvi_df$NDVI, 0.98, na.rm = TRUE)

# ============================================================
# 8. PLOT NDVI MAP
# ============================================================
p_ndvi <- ggplot() +
  geom_raster(data = ndvi_df, aes(x, y, fill = NDVI)) +
  geom_sf(data = india, fill = NA, color = "white", size = 0.5) +
  
  viridis::scale_fill_viridis(
    name = "NDVI",
    option = "viridis",
    limits = c(min_val, max_val),
    oob = scales::squish
  ) +
  
  coord_sf(
    xlim = range(ndvi_df$x),
    ylim = range(ndvi_df$y),
    expand = FALSE
  ) +
  
  labs(
    title = "NDVI (Summer 2020)"
  ) +
  
  annotation_scale(location = "bl", width_hint = 0.25) +
  annotation_north_arrow(
    location = "bl",
    height = unit(0.7, "cm"),
    width = unit(0.7, "cm"),
    style = north_arrow_fancy_orienteering
  ) +
  
  theme_minimal(base_size = 14) +
  theme(
    plot.background = element_rect(fill = "white", color = NA),
    panel.background = element_rect(fill = "white", color = NA),
    panel.grid = element_blank()
  )

print(p_ndvi)

# ============================================================
# 9. SAVE HIGH-RES NDVI PNG
# ============================================================
ggsave(
  filename = "India_NDVI_Summer2020.png",
  plot = p_ndvi,
  width = 10,
  height = 11,
  dpi = 400,
  bg = "white"
)

# ============================================================
# 10. LOAD RAINFALL RASTER
# ============================================================

rain <- rast("~climatechange/data/India/sattelite/MonsoonAvg_Rainfall_2020.tif")
india <- st_transform(india, crs = st_crs(rain))

# ============================================================
# 11. CLIP RAINFALL TO INDIA
# ============================================================
rain_india <- crop(rain, vect(india))
rain_india <- mask(rain_india, vect(india))

rain_df <- as.data.frame(rain_india, xy = TRUE)
colnames(rain_df) <- c("x", "y", "Rain")
rain_df <- rain_df[!is.na(rain_df$Rain), ]

min_val <- quantile(rain_df$Rain, 0.02)
max_val <- quantile(rain_df$Rain, 0.98)

# ============================================================
# 12. PLOT RAINFALL MAP
# ============================================================
p_rain <- ggplot() +
  geom_raster(data = rain_df, aes(x, y, fill = Rain)) +
  geom_sf(data = india, fill = NA, color = "white", size = 0.5) +
  
  viridis::scale_fill_viridis(
    name = "Rainfall (mm)",
    option = "mako",    
    limits = c(min_val, max_val),
    oob = scales::squish
  ) +
  
  coord_sf(
    xlim = range(rain_df$x),
    ylim = range(rain_df$y),
    expand = FALSE
  ) +
  
  labs(
    title = "Rain (Monsoon 2020)"
  ) +
  
  annotation_scale(location = "bl", width_hint = 0.25) +
  annotation_north_arrow(
    location = "bl",
    height = unit(0.7, "cm"),
    width = unit(0.7, "cm"),
    style = north_arrow_fancy_orienteering
  ) +
  
  theme_minimal(base_size = 14) +
  theme(
    plot.background = element_rect(fill = "white", color = NA),
    panel.background = element_rect(fill = "white", color = NA),
    panel.grid = element_blank()
  )

print(p_rain)

# ============================================================
# 13. SAVE RAINFALL PNG
# ============================================================
ggsave(
  filename = "India_Rainfall_Monsoon2020.png",
  plot = p_rain,
  width = 10,
  height = 11,
  dpi = 400,
  bg = "white"
)

# Combine the three maps into one row
three_panel <- p + p_ndvi + p_rain + 
  plot_layout(ncol = 3, guides = "collect") &
  theme(legend.position = "bottom")


three_panel

# Save 
ggsave(
  filename = "India_ThreePanel_2020.png",
  plot = three_panel,
  width = 18,    
  height = 6,
  dpi = 400,
  bg = "white"
)
