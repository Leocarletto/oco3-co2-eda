#EDA Spacial co2

install.packages(c("sf","terra","stars","ncdf4","tmap","leaflet","mapview",
                   "tidyterra","ggspatial","geobr","geodata","exactextractr",
                   "geosphere","dplyr","lubridate","ggplot2","qgisprocess"))


library(terra)
library(tidyverse)
library(dplyr)


r <- rast("data_allhours_sfc.nc")
time(r)

co2 <- terra::subset(r, grep("tcco2", names(r)))

lavras_xy <- cbind(-44.999, -21.245)
serie <- terra::extract(co2, lavras_xy)

ncol(serie)     # deve dar 217 (1 ID + 216 dados)
v <- unlist(serie[1, ])
v <- v[names(v) %in% names(co2)]   # mantém só as 216 colunas de CO2

df <- data.frame(data = time(co2), co2 = as.numeric(v))

df[format(df$data, "%m") == "12" &
     format(df$data, "%Y") %in% c("2019","2020"), ]

ggplot(df, aes(data, co2)) +
  geom_line(color = "#E69F00") +
  labs(title = "CO₂ sobre Lavras (CAMS EGG4, 2003–2020)",
       x = NULL, y = "XCO₂ (ppm)") +
  theme_minimal()