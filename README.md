
# Comparing Grooming Behavior Across Macaque Datasets

**Author:** Kaitlyn Nichols  
**Course:** BIOL 2214 - Introduction to Computational Biology  
**Virginia Tech | Fall 2026**

## Project Overview

The goal of this project was to develop a reusable R program for analyzing grooming behavior across three publicly available Assamese and Japanese macaque datasets.

The program identifies different grooming measurements, performs dataset-specific calculations, and generates graphs to help visualize grooming patterns.

## Requirements

- R
- RStudio (recommended)

All calculations were performed using base R. No additional packages are required.

## How to Run the Program

1. Click the green Code button on GitHub and select Download ZIP.
2. Unzip the downloaded folder.
3. Open Macaque_Grooming_Project.R in RStudio.
4. Set the working directory to the downloaded project folder using Session > Set Working Directory > To Source File Location.
5. Make sure the Data folder contains all three CSV files.
6. Click Source to run the entire script.
7. Numerical results will appear in the Console, and graphs will appear in the Plots tab.

## Program Features

- Automatic identification of grooming measurements
- Calculation of total grooming
- Group and individual grooming comparisons
- Identification of top grooming givers and receivers
- Grooming frequency and activity visualizations
- Pearson correlation calculation
- Automatic summary analysis of all three datasets

## Data Sources

### Dataset 1: Assamese Macaques

File: grooming_degree_data.csv

Sadoughi, B., Mundry, R., Schülke, O., & Ostner, J. (2024). Social network shrinking is explained by active and passive effects but not increasing selectivity with age in wild macaques. Dryad.

https://doi.org/10.5061/dryad.r4xgxd2mq

License: CC0 1.0

### Dataset 2: Japanese Macaques

File: grooming.csv

Lee, B., & Furuichi, T. (2026). Data and code from: Discriminative reactions to behaviour and social attributes of non-mother individuals in wild infant Japanese macaques on Yakushima. Dryad.

https://doi.org/10.5061/dryad.70rxwdc8d

License: CC0 1.0

### Dataset 3: Japanese Macaques

File: grooming_data.csv

Kaigaishi, Y. (2025). Raw data for polyadic grooming and network of Japanese macaques. Zenodo.

https://doi.org/10.5281/zenodo.15293877

License: Creative Commons Attribution 4.0 International

https://creativecommons.org/licenses/by/4.0/

## Data Attribution

All credit for the original datasets belongs to their respective authors. The datasets are included for educational purposes and to allow the results of this project to be reproduced. The original CSV files were not modified.

## Limitations
Differences in grooming measurements, sample sizes, and observation methods limit direct comparisons across the three datasets.
