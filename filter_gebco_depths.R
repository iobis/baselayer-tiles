library(sf)
library(dplyr)
library(ggplot2)

shapefile_path <- "gebco_2021_contours_osm/gebco_contours4osm.shp"
gebco_data <- st_read(shapefile_path, quiet = TRUE)
depth_column <- "DEPTH"

depth_summary <- gebco_data %>%
  st_drop_geometry() %>%
  select(!!sym(depth_column)) %>%
  count(!!sym(depth_column), sort = FALSE) %>%
  arrange(!!sym(depth_column)) %>%
  rename(Depth_Value = !!sym(depth_column), Feature_Count = n)

print(depth_summary)

gebco_data$length <- st_length(gebco_data)
hist(log10(gebco_data$length), breaks = 100)

limit <- 10000
units(limit) <- "m"
filtered <- gebco_data %>% 
  filter(DEPTH %in% c(-200, -500, -1000, -2000, -3000, -4000, -5000, -6000, -7000, -8000, -9000)) %>% 
  filter(length >= limit)

sf::write_sf(filtered, "gebco_2021_contours_osm/gebco_contours4osm_filtered.shp")
