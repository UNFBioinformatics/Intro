#
#
#
#
#
#
#
install.packages("palmerpenguins")
install.packages("ggplot2")
install.packages("tidyr")
install.packages("dplyr")
install.packages("maps")
install.packages("sf")
#
#
#
library(palmerpenguins)
library(ggplot2)
library(tidyr)
library(dplyr)  
library(maps)
library(sf)
#
#
#
#
#
#
#
#Count the number of columns in the dataset
ncol(penguins)

#Provide name of a column for each data type in the dataset
str(penguins)

#Data types in the dataset include numeric, integer, and factor. For example, the column "bill_length_mm" is numeric, "flipper_length_mm" is integer, and "species" is a factor.

#How many penguins do we have in the dataset?
nrow(penguins)

#Compare male and female counts, including missing values, in the dataset
table(penguins$sex, useNA = "ifany")

#Create dataframes containing the records for each sex
pmale <- penguins %>% filter(sex == "male")
pfemale <- penguins %>% filter(sex == "female")

#The representations of male and female penguins are near to equal, with 168 males and 165 females. There are 11 penguins with missing sex data.

#Compare species counts in the dataset
table(penguins$species)

#The representation of species in the dataset is unequal, with 152 Adelie penguins, 68 Chinstrap penguins, and 124 Gentoo penguins.

#Create dataframes for each species
pAdel <- penguins %>% filter(species == "Adelie")
pChin <- penguins %>% filter(species == "Chinstrap")
pGen <- penguins %>% filter(species == "Gentoo")

#Compare island counts in the dataset 
table(penguins$island)

#The representation of islands in the dataset is unequal, with 168 penguins on Biscoe, 124 penguins on Dream, and 52 penguins on Torgersen.

#Create dataframes for each island
iBis <- penguins %>% filter(island == "Biscoe")
iDream <- penguins %>% filter(island == "Dream")
iTorg <- penguins %>% filter(island == "Torgersen")



#
#
#

#Statistical summary of the dataset
summary(penguins)

#
#
#

str(penguins)

#
#
#

penguins_long <- pivot_longer(penguins, cols = c(bill_length_mm, bill_depth_mm, flipper_length_mm, body_mass_g), names_to = "measurement", values_to = "value")

#
#
#

View(penguins_long)

#
#
#
#

sex_tests <- penguins_long %>% filter(!is.na(sex), !is.na(value)) %>% group_by(measurement) %>% summarise(p_value = t.test(value ~ sex)$p.value, .groups = "drop") %>% mutate(adjusted_p_value = p.adjust(p_value, method = "holm"))

ggplot(penguins_long %>% filter(!is.na(sex)), aes(x=sex, y=value, fill=sex)) + geom_boxplot(na.rm=TRUE)+ facet_wrap(~measurement, scales="free_y") + geom_text(data=sex_tests, aes(x=1.5, y=Inf, label=paste0("Adjusted p=", signif(adjusted_p_value,3))), inherit.aes=FALSE, vjust=1.5, size=3) + labs(title="Penguin Measurements by Sex", x="Sex", y="Measurement") + scale_fill_brewer(palette = "Set2") + theme_classic() + theme(plot.title=element_text(face="bold",size=14), strip.text=element_text(face="bold"))

#
#
#
#
#

species_tests <- penguins %>% pivot_longer(cols = c(bill_length_mm, bill_depth_mm, flipper_length_mm, body_mass_g), names_to = "measurement", values_to = "value") %>% group_by(measurement) %>% summarise(P_value=summary(aov(value~species))[[1]][["Pr(>F)"]][1], .groups = "drop") %>% mutate(adjusted_P_value = p.adjust(P_value, method = "holm"))

bill_test_label <- data.frame(measurement = "bill_length_mm", label = paste0("Adjusted p=", signif(species_tests$adjusted_P_value[species_tests$measurement == "bill_length_mm"], 3))) 

ggplot(penguins, aes(x=bill_length_mm, y=bill_depth_mm, color=species)) + geom_jitter (na.rm=TRUE) + labs(title="Bill Length vs Bill Depth by Species", x="Bill Length (mm)", y="Bill Depth (mm)", color="Species") + scale_color_brewer(palette = "Dark2") + theme_minimal() + theme(plot.title=element_text(face="bold",size=14), legend.title=element_text(face="bold")) + geom_label(data=bill_test_label, aes(x=Inf, y=Inf, label=label), inherit.aes=FALSE, hjust=1.05,vjust=1.1, size=3)

#
#
#
#
#

ggplot(penguins, aes(x=island, fill=species)) + geom_bar() + labs(title="Penguin Species Distribution by Island", x="Island", y="Number of Penguins", fill="Species") + scale_fill_brewer(palette = "Set2") + theme_classic() + theme(plot.title=element_text(face="bold",size=14), legend.position="bottom", legend.title=element_text(face="bold"))

#
#
#

sex_tests

#
#
#
#
#

antarctica_map <- map_data("world", region = "Antarctica")

study_sites <- data.frame(site = c("Palmer Station", "Biscoe Islands", "Dream Island", "Torgersen Island"),lon = c(-64.053, -65.500, -64.233, -64.083),lat = c(-64.774, -65.433, -64.733, -64.767))

ggplot(antarctica_map, aes(x = long, y = lat, group = group)) + geom_polygon(fill = "aliceblue", color = "steelblue4", linewidth = 0.3) + geom_point(data = study_sites, aes(x = lon, y = lat, color = site), inherit.aes = FALSE, size = 3) + coord_cartesian(xlim = c(-80, -50), ylim = c(-75, -60)) + labs(title = "Palmer Station and Study Islands on the Antarctic Peninsula", x = "Longitude", y = "Latitude",color = "Location") + theme_minimal()
#
#
#
#
#

add_coast <- st_read("data/add_coastline_medium_res_polygon_v7_13.shp", quiet = TRUE)


study_sites <- data.frame(site = c("Palmer Station", "Biscoe Islands", "Dream Island", "Torgersen Island"),lon = c(-64.053, -65.500, -64.233, -64.083),lat = c(-64.774, -65.433, -64.733, -64.767))


sites_sf <- st_as_sf(study_sites, coords = c("lon", "lat"), crs = 4326) %>% st_transform(crs = st_crs(add_coast))


palmer_bbox <- st_bbox(c(xmin = -66.5, ymin = -66.0, xmax = -63.0, ymax = -64.2),crs = st_crs(4326)) %>% st_as_sfc() %>% st_transform(crs = st_crs(add_coast)) %>% st_bbox()


#
#
#
