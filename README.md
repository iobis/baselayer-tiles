# baselayer-tiles

```
ogr2ogr -f GeoJSON land.geojson land-polygons-complete-4326/land_polygons.shp 
tippecanoe -o land.mbtiles -z12 -Z0 -l land land.geojson
mb-util land.mbtiles land_tiles --image_format=pbf

ogr2ogr -f GeoJSON gebco_filtered.geojson gebco_2021_contours_osm/gebco_contours4osm_filtered.shp
tippecanoe --force -o gebco_filtered.mbtiles -z12 -Z0 gebco_filtered.geojson

tippecanoe --force -o ebsa.mbtiles -z12 -Z0 ebsa.geojson
mb-util ebsa.mbtiles ebsa_tiles --image_format=pbf
```
