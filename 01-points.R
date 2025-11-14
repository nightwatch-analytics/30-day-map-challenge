library(dplyr)
library(ggplot2)
library(HistData)
library(sf)

streets <- st_as_sf(Snow.streets, coords = c("x", "y")) %>%
  group_by(street) %>%
  summarize(geometry = st_combine(geometry)) %>%
  st_cast("LINESTRING")

pumps <- st_as_sf(Snow.pumps, coords = c("x", "y"))

deaths <- st_as_sf(Snow.deaths, coords = c("x", "y"))

ggplot() +
  geom_sf(data = streets) +
  geom_sf(data = deaths) +
  geom_sf(
    data = pumps, fill = "deepskyblue3",
    color = "black", # Outline color
    shape = 21, # Allows separate fill + border
    size = 4,
    stroke = 0.5
  ) +
  labs(
    title = "Cholera Outbreak, 1854",
    subtitle = "Soho District, London"
  ) +
  theme_void()

ggsave("01-points.jpg",
       width = 5, height = 5, dpi = 1200,
       path = "/Users/Mohr/Documents/analysis/30-day-map-challenge/maps"
)
