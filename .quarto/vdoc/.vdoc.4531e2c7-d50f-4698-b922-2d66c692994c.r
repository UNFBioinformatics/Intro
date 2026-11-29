#
#
#
#
#
#
#
#
#
#
#
library(palmerpenguins)
library(tidyverse)
library(ggplot2)
#
#
#
#
#
#
#
#Count the number of columns in the dataset
ncol(penguins)
#
#
#
#
#
#Examine the data types of each column
str(penguins)

#Examples of different data types: 
#Numeric: bill_length_mm
#Integer: year
#Factor: species
#Factor: island
#
#
#
#
#
# Count the total number of penguins in the dataset 
nrow(penguins)
#
#
#
#
#

# Count the number of male and female penguins

table(penguins$sex, useNA= "ifany") 
#Create a dataframe containing only male penguins 
pmale <- dplyr::filter(penguins, sex == "male") 
#Create a dataframe contanining only female penguins 
pfemale <- dplyr::filter(penguins, sex == "female") 
# Compare the number of penguins in each dataframe 
nrow(pmale) 
nrow(pfemale)
#
#
#
#
#
# Count the number of penguins from each species 
table(penguins$species)

#Create a dataframe for Adelie penguins 
pAdel <- dplyr::filter(penguins, species == "Adelie")

#Create a dataframe for chinstrap penguins 
pChin <- dplyr::filter(penguins, species == "Chinstrap")

#Create a dataframe for Gentoo penguins 
pGen <- dplyr::filter(penguins, species == "Gentoo")

#Compare the number of penguins in each dataframe 
nrow(pAdel)
nrow(pChin)
nrow(pGen)
#
#
#
#
#
# Count the number of penguins on each island 
table(penguins$island)

#Create a dataframe for Biscoe Island
iBis <- dplyr::filter(penguins, island == "Biscoe")

#Create a dataframe for Dream Island
iDream <- dplyr::filter(penguins, island == "Dream")

#Create a dataframe for Torgersen Island 
iTorg <- dplyr::filter(penguins, island == "Torgersen")

#Compare the number of penguins on each island
nrow(iBis)
nrow(iDream) 
nrow(iTorg) 
#
#
#
#
#
#
#
# FINALsex: compare body mass between male anf female penguins 
sex_test <- t.test(body_mass_g ~ sex, data=penguins)

ggplot2::ggplot(penguins, aes( x=sex, y=body_mass_g, fill=sex)) + geom_boxplot(na.rm = TRUE) + labs(title = 'Body Mass by Penguin Sex', subtitle = paste("Welch t-test p-value:", format.pval(sex_test$p.value, digits = 3)), x = "Sex", y = "Body mass (g)", fill="Sex") + theme_minimal() + theme(plot.title = element_text(face = "bold", size= 14), legend.position = "none")
#
#
#
#
#
#
#
#
#
# FINALspecies: Compare the flipper lenght among the three species 
species_test <- aov(flipper_length_mm ~ species, data = penguins) 
species_p <- summary(species_test) [[1]][["Pr(>F)"]][1]

ggplot2::ggplot(penguins, aes( x=species, y=flipper_length_mm, fill=species)) + geom_boxplot(na.rm = TRUE) + labs(title = 'Flipper length by Penguin Species', subtitle = paste("One-way ANOVA p-value:", format.pval(species_p, digits = 3)), x = "Species", y = "Flipper length (mm)", fill="species") + theme_minimal() + theme(plot.title = element_text(face = "bold", size=14), legend.position = "none")
#
#
#
#
#
#
#
# FINALisland: Show the number of each species on each island
ggplot2::ggplot(penguins, aes( x=island, fill=species)) + geom_bar() + labs(title = 'Penguin species accross Antartic Islands', x = "island", y = "Number of penguins", fill="Species") + theme_minimal() + theme(plot.title = element_text(face = "bold", size=14), axis.text.x = element_text(angle = 0, hjust=0.5))
#
#
#
