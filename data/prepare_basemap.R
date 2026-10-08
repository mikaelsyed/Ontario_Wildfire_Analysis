# One-off: download Natural Earth (public domain) boundaries and save the
# Ontario outline and Great Lakes used as the basemap in the report.
# Run from the project folder: Rscript data/prepare_basemap.R

library(sf)
library(rnaturalearth)
sf_use_s2(FALSE)

provinces <- ne_download(scale = 50, type = "admin_1_states_provinces_lakes",
                         category = "cultural", returnclass = "sf")
ontario <- provinces[provinces$name == "Ontario" & provinces$admin == "Canada", "name"]

lakes <- ne_download(scale = 50, type = "lakes", category = "physical", returnclass = "sf")
great_lakes <- lakes[lakes$name %in% c("Lake Superior", "Lake Michigan", "Lake Huron",
                                       "Lake Erie", "Lake Ontario", "Lake Nipigon",
                                       "Lake of the Woods", "Lake Nipissing", "Lake Simcoe"), "name"]

neighbours <- provinces[provinces$name %in% c("Manitoba", "Quebec", "Minnesota", "Wisconsin",
                                              "Michigan", "Ohio", "Pennsylvania", "New York"), "name"]

st_write(ontario, "data/ontario.gpkg", delete_dsn = TRUE, quiet = TRUE)
st_write(great_lakes, "data/great_lakes.gpkg", delete_dsn = TRUE, quiet = TRUE)
st_write(neighbours, "data/neighbours.gpkg", delete_dsn = TRUE, quiet = TRUE)
