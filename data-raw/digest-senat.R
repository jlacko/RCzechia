# načte mapu senátních okrsků
#
# big fat warning: je zcela nezbytné pouštět na starém PROJ 4.9.3 !!!
#


library(sf)
library(dplyr)

rozhodne_datum <- "2026-01"

senat_high_res <- st_read("./data-raw/senat_20260101.geojson", stringsAsFactors = F) %>%
  st_transform("EPSG:4326") %>%
  st_make_valid() %>%
  st_cast() %>%
  select(obvod, sidlo, nazev_vo)

senat_low_res <- senat_high_res %>%
  rmapshaper::ms_simplify(keep = 1/6,
                          keep_shapes = T) %>%
  st_cast("MULTIPOLYGON")

saveRDS(senat_high_res, paste0("./data-backup/senat-high-", rozhodne_datum, ".rds"))
saveRDS(senat_low_res, paste0("./data-backup/senat-low-", rozhodne_datum, ".rds"))

