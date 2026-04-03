library(sf)
library(dplyr)

# Load municipality shapefile
phl_muni <- st_read(
  "H:/My Drive/CTU/THESIS/gadm41_PHL_shp/gadm41_PHL_2.shp",
  quiet = TRUE
)

phl_muni <- st_transform(phl_muni, 4326)

# Load hazard scores
hazard_tbl <- read.csv(
  "H:/My Drive/CTU/THESIS/Municipality_MDWKDE_Hazard_Scores.csv",
  stringsAsFactors = FALSE
)

# Normalize hazard score (0–1)
hazard_tbl <- hazard_tbl %>%
  mutate(
    Hazard_Score = (MDWKDE_mean - min(MDWKDE_mean, na.rm = TRUE)) /
                   (max(MDWKDE_mean, na.rm = TRUE) -
                    min(MDWKDE_mean, na.rm = TRUE))
  )

# Recompute hazard class from normalized score
hazard_tbl <- hazard_tbl %>%
  mutate(
    Hazard_Class = case_when(
      Hazard_Score >= 0.80 ~ "Very High",
      Hazard_Score >= 0.60 ~ "High",
      Hazard_Score >= 0.40 ~ "Moderate",
      Hazard_Score >= 0.20 ~ "Low",
      TRUE ~ "Very Low"
)
  )

# Renaming Compostela Valley to Davao de Oro
phl_muni <- phl_muni %>%
  mutate(
    NAME_1 = ifelse(NAME_1 == "Compostela Valley", "Davao de Oro", NAME_1)
  )

hazard_tbl <- hazard_tbl %>%
  mutate(
    Province = ifelse(Province == "Compostela Valley", "Davao de Oro", Province)
  )

# Join to municipality shapefile
phl_muni_hazard <- phl_muni %>%
  left_join(
    hazard_tbl,
    by = c(
      "NAME_1" = "Province",
      "NAME_2" = "Municipality"
    )
  )

summary(phl_muni_hazard$Hazard_Score)

# Export GeoJSON
st_write(
  phl_muni_hazard,
  "municipality_hazard.geojson",
  delete_dsn = TRUE
)