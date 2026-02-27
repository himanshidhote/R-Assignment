install.packages("tidyverse")
install.packages("ggplot2")
install.packages("dplyr")
install.packages("readr")

install.packages("corrplot")
install.packages("GGally")

# Load libraries
library(tidyverse)
library(ggplot2)
library(dplyr)
library(readr)
library(corrplot)
library(GGally)

data <- read.csv("C:/Users/himan/Downloads/archive (3)/StudentsPerformance.csv")
head(data)
str(data)


# Check missing values
colSums(is.na(data))

# Rename columns (if needed)
colnames(data) <- c("Gender", "Race", "Parental_Education",
                    "Lunch", "Test_Prep",
                    "Math", "Reading", "Writing")

# Convert categorical variables
data$Gender <- as.factor(data$Gender)
data$Race <- as.factor(data$Race)
data$Parental_Education <- as.factor(data$Parental_Education)
data$Lunch <- as.factor(data$Lunch)
data$Test_Prep <- as.factor(data$Test_Prep)

data$Average <- (data$Math + data$Reading + data$Writing)/3

head(data)
dim(data)

ggplot(data, aes(x=Gender, fill=Gender)) +
  geom_bar() +
  theme_minimal() +
  ggtitle("Gender Distribution")

ggplot(data, aes(x=Average)) +
  geom_histogram(fill="blue", bins=30) +
  theme_minimal() +
  ggtitle("Average Score Distribution")

ggplot(data, aes(x=Gender, y=Average, fill=Gender)) +
  geom_boxplot() +
  theme_minimal() +
  ggtitle("Average Score by Gender")

ggplot(data, aes(x=Lunch, y=Average, fill=Lunch)) +
  geom_boxplot() +
  theme_minimal() +
  ggtitle("Performance by Lunch Type")
ggplot(data, aes(x=Test_Prep, y=Average, fill=Test_Prep)) +
  geom_boxplot() +
  theme_minimal() +
  ggtitle("Test Preparation vs Performance")


cor_matrix <- cor(data[,c("Math","Reading","Writing","Average")])

corrplot(cor_matrix, method="circle")

ggpairs(data[,c("Math","Reading","Writing","Average")])


install.packages("patchwork")
library(patchwork)

p1 <- ggplot(data, aes(x=Gender, fill=Gender)) + geom_bar()
p2 <- ggplot(data, aes(x=Average)) + geom_histogram(bins=30)
p3 <- ggplot(data, aes(x=Test_Prep, y=Average)) + geom_boxplot()

p1 + p2 + p3

ggsave("Gender_Distribution.png")
ggsave("Average_Distribution.png")
