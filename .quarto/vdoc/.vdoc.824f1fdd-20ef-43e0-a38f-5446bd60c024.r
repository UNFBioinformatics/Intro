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
install.packages("ggpubr")
install.packages("dplyr")
```
#
library(palmerpenguins)
library(ggplot2)
library(tidyr)
library(ggpubr)
library(dplyr)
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

We have 8 columns in the dataset, which include both numeric and categorical data types. The numeric columns are bill_length_mm, bill_depth_mm, flipper_length_mm, and body_mass_g. The categorical columns are species, island, sex, and year.

#How many penguins do we have in the dataset?
nrow(penguins)

#Compare male and female counts, including missing values, in the dataset
table(penguins$sex)

#Create dataframes containing the records for each sex
pmale <- sum(penguins$sex == "male", na.rm = TRUE)
pfemale <- sum(penguins$sex == "female", na.rm = TRUE)

There are 168 males and 165 females in the dataset, so they are close to equally represented. However, there are 19 penguins with missing sex information, which could affect the analysis.

#Compare species counts in the dataset
table(penguins$species)

#Create dataframes for each species
pAdelie <- sum(penguins$species == "Adelie", na.rm = TRUE)
pChinstrap <- sum(penguins$species == "Chinstrap", na.rm = TRUE)
pGentoo <- sum (penguins$species == "Gentoo", na.rm = TRUE) 

#Compare island counts in the dataset 
table(penguins$island)

#Create dataframes for each island
iBis <- sum(penguins$island == "Biscoe", na.rm = TRUE)
iDream <- sum(penguins$island == "Dream", na.rm = TRUE)
iTorg <- sum(penguins$island == "Torgersen", na.rm = TRUE) 
#
#
#
#

sexdata <- penguins |> pivot_longer(cols = c("bill_length_mm", "bill_depth_mm", "flipper_length_mm", "body_mass_g"), names_to = "measurement", values_to = "value") |> tidyr::drop_na(sex, value)

ggplot(sexdata, aes(x=sex, y=value, fill=sex)) + geom_boxplot() + facet_wrap(~measurement, scales = "free_y") + stat_compare_means(method="t.test", label = "p = {p.value}") + labs(title = "Penguin Measurements by Sex", x = "Sex", y = "Measurement") + scale_fill_brewer(palette = Set2) + theme_minimal() + theme(legend.position = "none")

sexdata |> group_by(measurement) |> summarise(p_value = t.test(value ~ sex)$p.value)
#
#
#
#
#
speciesdata <- tidyr::drop_na(penguins, species, bill_length_mm, bill_depth_mm, flipper_length_mm)

ggplot(speciesdata, aes(x=bill_length_mm, y=flipper_length_mm, color=species)) + geom_point(size=2, alpha=0.75) geom_smooth(method="lm", se=FALSE) + labs(title= "Bill and Flipper Measurements by Species", x= "Bill length(mm)", y="Flipper length(mm)", color="Species") + scale_fill_brewer(palette = "Dark2") + theme_minimal()

aov(bill_length_mm ~ species, data = speciesdata)
#
#
#
#
#

ggplot(penguins, aes(x=island, fill=species)) + geom_bar() + labs(title= "Penguins Species distribution by island", x= "Island", y= "Number of Species", fill="species") + scale_fill_brewer(palette = "Set2") + theme_minimal()
#
#
#
