# Macaque Grooming Project
# Comparing Grooming Behavior Across Macaque Datasets

# -----------------------------------
# 1. Import all three datasets
# -----------------------------------

# Set the working directory to the Macaque_Grooming_Project
# folder before running this script.

# Dataset 1: Assamese macaques
grooming <- read.csv("Data/grooming_degree_data.csv")

# Dataset 2: Japanese macaques
grooming2 <- read.csv("Data/grooming.csv")

# Dataset 3: Japanese macaques
grooming3 <- read.csv("Data/grooming_data.csv")

# Store datasets together for automatic analysis
datasets <- list(grooming, grooming2, grooming3)


# -----------------------------------
# 2. Reusable function: Identify dataset format
# -----------------------------------
identify_grooming <- function(data) {
  
  columns <- colnames(data)
  format <- "Unknown dataset format"
  
  for (i in 1:length(columns)) {
    
    if (columns[i] == "groom_count") {
      format <- "Grooming counts"
      
    } else if (columns[i] == "grooming") {
      format <- "Grooming intervals"
      
    } else if (columns[i] == "time_min") {
      format <- "Grooming duration"
    }
  }
  
  return(format)
}

# -----------------------------------
# 3. Reusable function: Calculate total grooming
# -----------------------------------
calculate_grooming <- function(data) {
  
  format <- identify_grooming(data)
  
  if (format == "Grooming counts") {
    total <- sum(data$groom_count)
    
  } else if (format == "Grooming intervals") {
    total <- sum(data$grooming)
    
  } else if (format == "Grooming duration") {
    total <- sum(data$time_min)
    
  } else {
    return("Unknown dataset format")
  }
  
  return(total)
}

# ===================================
# DATASET 1: ASSAMESE MACAQUES
# ===================================

# -----------------------------------
# 4. Dataset 1: Functions for individual grooming
# -----------------------------------
# Calculate grooming given by one macaque
grooming_given <- function(data, macaque) {
  
  total <- sum(data$groom_count[data$actor == macaque])
  
  return(total)
}

# Calculate grooming received by one macaque
grooming_received <- function(data, macaque) {
  
  total <- sum(data$groom_count[data$receiver == macaque])
  
  return(total)
}


# -----------------------------------
# 5. Dataset 1: Functions for group comparisons
# -----------------------------------

# Calculate total grooming counts for one group
group_grooming <- function(data, group_name) {
  
  total <- sum(data$groom_count[data$group == group_name])
  
  return(total)
}

# Calculate average grooming frequency for one group
group_frequency <- function(data, group_name) {
  
  average <- mean(data$groom_freq[data$group == group_name])
  
  return(average)
}


# -----------------------------------
# 6. Dataset 1: Total grooming counts by group
# Slide 9
# -----------------------------------

groups <- levels(as.factor(grooming$group))

group_counts <- c()

for (i in 1:length(groups)) {
  group_counts[i] <- group_grooming(grooming, groups[i])
}

names(group_counts) <- groups

print(group_counts)

# Create total grooming counts barplot
bar_positions <- barplot(group_counts,
                         main = "Total Grooming Counts by Macaque Group",
                         xlab = "Macaque Group",
                         ylab = "Total Grooming Count",
                         col = "lightblue",
                         ylim = c(0, 4500))

# Display counts above each bar
text(bar_positions,
     group_counts + 100,
     group_counts)


# -----------------------------------
# 7. Dataset 1: Average grooming frequency
# Slide 10
# -----------------------------------

group_averages <- c()

for (i in 1:length(groups)) {
  group_averages[i] <- group_frequency(grooming, groups[i])
}

names(group_averages) <- groups

print(group_averages)

# Scale values for easier graph reading
scaled_averages <- group_averages * 1000000

# Create average grooming frequency barplot
bar_positions <- barplot(scaled_averages,
                         main = "Average Grooming Frequency by Macaque Group",
                         xlab = "Macaque Group",
                         ylab = "Average Grooming Frequency (x10^-6)",
                         col = "pink",
                         ylim = c(0, 14))

# Display average frequency values above bars
text(bar_positions,
     scaled_averages + 0.4,
     c("6.29", "6.16", "5.45", "11.28", "9.97"))


# -----------------------------------
# 8. Dataset 1: Grooming frequency boxplot
# Slide 11
# -----------------------------------

boxplot(groom_freq ~ group,
        data = grooming,
        main = "Grooming Frequency Across Macaque Groups",
        xlab = "Macaque Group",
        ylab = "Grooming Frequency",
        col = "yellow")


# -----------------------------------
# 9. Dataset 1: Top grooming givers and receivers
# Slide 12
# Includes all macaques tied for the highest count
# -----------------------------------

for (i in 1:length(groups)) {
  
  # Select one group
  group_data <- grooming[grooming$group == groups[i], ]
  
  # Identify all actors and receivers
  macaques <- levels(as.factor(group_data$actor))
  receivers <- levels(as.factor(group_data$receiver))
  
  # Include macaques that only received grooming
  for (j in 1:length(receivers)) {
    
    found <- FALSE
    
    for (k in 1:length(macaques)) {
      
      if (receivers[j] == macaques[k]) {
        found <- TRUE
      }
    }
    
    if (found == FALSE) {
      macaques <- c(macaques, receivers[j])
    }
  }
  
  # Calculate grooming given and received
  given_counts <- c()
  received_counts <- c()
  
  for (j in 1:length(macaques)) {
    
    given_counts[j] <- grooming_given(group_data, macaques[j])
    received_counts[j] <- grooming_received(group_data, macaques[j])
  }
  
  # Find highest grooming counts
  top_given <- max(given_counts)
  top_received <- max(received_counts)
  
  # Display results, including ties
  print(groups[i])
  
  print("Top grooming givers (including ties):")
  print(macaques[given_counts == top_given])
  print(top_given)
  
  print("Top grooming receivers (including ties):")
  print(macaques[received_counts == top_received])
  print(top_received)
}


# ===================================
# END OF DATASET 1
# ===================================


# ===================================
# DATASET 2: JAPANESE MACAQUES
# ===================================


# -----------------------------------
# 10. Dataset 2: Function for grooming activity
# -----------------------------------

# Calculate total grooming intervals for one macaque
grooming_activity <- function(data, macaque) {
  
  total <- sum(data$grooming[data$subject == macaque])
  
  return(total)
}


# -----------------------------------
# 11. Dataset 2: Grooming activity by subject
# Slide 13
# -----------------------------------

# Identify all macaque subjects
subjects <- levels(as.factor(grooming2$subject))

# Store grooming activity for each subject
activity <- c()

# Calculate grooming activity for every macaque
for (i in 1:length(subjects)) {
  
  activity[i] <- grooming_activity(grooming2, subjects[i])
  
}

# Label each result with the macaque ID
names(activity) <- subjects

# Display grooming activity for all subjects
print(activity)


# -----------------------------------
# 12. Dataset 2: Total recorded grooming intervals
# -----------------------------------

# Calculate total grooming activity in Dataset 2
total_activity <- calculate_grooming(grooming2)

print("Total recorded grooming intervals:")
print(total_activity)


# -----------------------------------
# 13. Dataset 2: Highest and lowest grooming activity
# -----------------------------------

# Find the highest and lowest recorded activity
highest_activity <- max(activity)
lowest_activity <- min(activity)

print("Macaque(s) with highest grooming activity:")
print(subjects[activity == highest_activity])
print(highest_activity)

print("Macaque(s) with lowest grooming activity:")
print(subjects[activity == lowest_activity])
print(lowest_activity)


# -----------------------------------
# 14. Dataset 2: Grooming activity bar graph
# Slide 13
# -----------------------------------

barplot(activity,
        main = "Grooming Activity in Japanese Macaques",
        xlab = "Macaque Subject",
        ylab = "Recorded Grooming Intervals",
        col = "purple")


# ===================================
# END OF DATASET 2
# ===================================


# ===================================
# DATASET 3: JAPANESE MACAQUES
# ===================================


# -----------------------------------
# 15. Dataset 3: Functions for grooming duration
# -----------------------------------

# Calculate dyadic grooming duration given by one macaque
duration_given <- function(data, macaque) {
  
  total <- sum(data$time_min[data$groomerID == macaque &
                               data$form == "dyadic"])
  
  return(total)
}

# Calculate dyadic grooming duration received by one macaque
duration_received <- function(data, macaque) {
  
  total <- sum(data$time_min[data$groomeeID == macaque &
                               data$form == "dyadic"])
  
  return(total)
}


# -----------------------------------
# 16. Dataset 3: Identify all macaques
# -----------------------------------

# Identify macaques that gave grooming
all_macaques <- levels(as.factor(grooming3$groomerID))

# Identify macaques that received grooming
receivers <- levels(as.factor(grooming3$groomeeID))

# Include macaques that only received grooming
for (i in 1:length(receivers)) {
  
  found <- FALSE
  
  for (j in 1:length(all_macaques)) {
    
    if (receivers[i] == all_macaques[j]) {
      found <- TRUE
    }
  }
  
  if (found == FALSE) {
    all_macaques <- c(all_macaques, receivers[i])
  }
}

print("Number of macaques in Dataset 3:")
print(length(all_macaques))


# -----------------------------------
# 17. Dataset 3: Grooming given and received
# -----------------------------------

# Store grooming durations
given3 <- c()
received3 <- c()

# Calculate grooming duration for every macaque
for (i in 1:length(all_macaques)) {
  
  given3[i] <- duration_given(grooming3, all_macaques[i])
  received3[i] <- duration_received(grooming3, all_macaques[i])
  
}

# Label results with macaque IDs
names(given3) <- all_macaques
names(received3) <- all_macaques

# Display grooming duration for each macaque
for (i in 1:length(all_macaques)) {
  
  print(all_macaques[i])
  print(given3[i])
  print(received3[i])
  
}


# -----------------------------------
# 18. Dataset 3: Grooming given vs. received graph
# Slide 14
# -----------------------------------

plot(given3, received3,
     main = "Grooming Given vs. Received in Japanese Macaques",
     xlab = "Grooming Duration Given (minutes)",
     ylab = "Grooming Duration Received (minutes)",
     col = "blue")


# -----------------------------------
# 19. Dataset 3: Correlation calculation
# Slide 14
# -----------------------------------

# Calculate average grooming given and received
mean_given <- mean(given3)
mean_received <- mean(received3)

# Calculate differences from each average
difference_given <- given3 - mean_given
difference_received <- received3 - mean_received

# Calculate numerator
numerator <- sum(difference_given * difference_received)

# Calculate denominator
denominator <- sqrt(sum(difference_given^2) *
                      sum(difference_received^2))

# Calculate correlation
correlation <- numerator / denominator

print("Correlation between grooming given and received:")
print(correlation)


# -----------------------------------
# 20. Dataset 3: Total grooming duration
# -----------------------------------

# Total duration recorded across all grooming forms
total_duration <- calculate_grooming(grooming3)

print("Total grooming duration across all forms:")
print(total_duration)


# ===================================
# END OF DATASET 3
# ===================================

# ===================================
# AUTOMATIC ANALYSIS OF ALL DATASETS
# ===================================

# -----------------------------------
# 21. Reusable function: Analyze grooming datasets
# -----------------------------------

analyze_grooming <- function(data) {
  
  # Identify the dataset format
  format <- identify_grooming(data)
  
  # Calculate total grooming
  total <- calculate_grooming(data)
  
  # Display dataset format and total
  print("===================================")
  print(paste("Dataset format:", format))
  print(paste("Total grooming:", total))
  print("===================================")
  
  # Dataset 1: Analyze all macaque groups
  if (format == "Grooming counts") {
    
    groups <- levels(as.factor(data$group))
    
    for (i in 1:length(groups)) {
      
      print(paste("Group:", groups[i],
                  "| Total count:", group_grooming(data, groups[i]),
                  "| Average frequency:", group_frequency(data, groups[i])))
      
    }
  }
  
  # Dataset 2: Analyze all macaque subjects
  if (format == "Grooming intervals") {
    
    subjects <- levels(as.factor(data$subject))
    
    for (i in 1:length(subjects)) {
      
      print(paste("Macaque:", subjects[i],
                  "| Grooming intervals:", grooming_activity(data, subjects[i])))
      
    }
  }
  
  # Dataset 3: Analyze grooming given and received
  if (format == "Grooming duration") {
    
    all_macaques <- levels(as.factor(data$groomerID))
    receivers <- levels(as.factor(data$groomeeID))
    
    # Include macaques that only received grooming
    for (i in 1:length(receivers)) {
      
      found <- FALSE
      
      for (j in 1:length(all_macaques)) {
        
        if (receivers[i] == all_macaques[j]) {
          found <- TRUE
        }
      }
      
      if (found == FALSE) {
        all_macaques <- c(all_macaques, receivers[i])
      }
    }
    
    # Calculate grooming for every macaque
    for (i in 1:length(all_macaques)) {
      
      print(paste("Macaque:", all_macaques[i],
                  "| Given (minutes):", duration_given(data, all_macaques[i]),
                  "| Received (minutes):", duration_received(data, all_macaques[i])))
      
    }
  }
}


# -----------------------------------
# 22. Run automatic analysis on all datasets
# -----------------------------------

for (i in 1:length(datasets)) {
  
  analyze_grooming(datasets[[i]])
  
}

# ===================================
# END OF MACAQUE GROOMING PROJECT
# ===================================
