###################
# PLE_Slopes-FakeData_Practice_Problem_4.R
# Design: Robert Toms
# Author: Cat Koy
###################

#####################
# SCENARIO:
# You're working on your SRP project, and you need to figure out which subjects are having an increase in psychotic-like experiences (PLEs).

####### Your mission, should you choose (fixed spelling mistake yw) to accept it: #########
# - Use this fake dataset: Fake_PLE_data.csv
# - its data dictionary
# - to calculate trajectories of PLEs for each subject.
# - To check your work, find the range of the slopes.
#
# EXTRA CREDIT: Once you've calculated PLE trajectories, calculate Z-Scores(no) for them, 
# to determine how many standard deviations from the mean their trajectory is.

###### TIPS

######## REMEMBER TO MAINTAIN BEST PRACTICES
# - set a data path that can be easily swapped out if someone wants to use your code.  (check)
# - comment sufficiently so readers understand what you're doing and why.  (i tried)
# - break it into sections, if need be (check)
# - rename things so they're human-readable(erm)
# - try not to vibe code, since this is a learning experience. That's like hiring a translator when the goal is to learn a new language.(am i bilingual)

############# START YOUR WORK BELOW #######################
################### GOOD LUCK #############################


# 0--0--0--0--0--0--0--0--0--0//
# 1. SETUP & LOAD DATA
# 0--0--0--0--0--0--0--0--0--0//

# Load libraries
library(dplyr)     # For data manipulation
library(broom)    # For tidy model extraction

# Set data path (the robert way)
data_path <- "/Users/ckoy/Downloads/"

# Read data
ple_data <- read.csv(paste0(data_path, 'Fake_PLE_Data.csv'))

# Rename columns (not super necessary lowk)
ple_data <- ple_data %>%
  rename(                                  #attempt at rename
    age_years = age,                      #unit added      
    total_ple_score = ple_total,         #score
    total_bother_score = bother_total   #score x2
  )

# Inspect the data
cat("Dataset dimensions:", dim(ple_data), "\n")
cat("Number of unique subjects:", length(unique(ple_data$participant_id)), "\n\n")

# 0--0--0--0--0--0--0--0--0--0--0//
# 2. CALCULATE FOR ALL PARTICIPANTS
# 0--0--0--0--0--0--0--0--0--0--0//

# Fit linear model for each participant ---> slope
trajectories <- ple_data %>%
  group_by(participant_id) %>%                               # Split by participant
  do({                                                      # For each participant:
    model <- lm(total_bother_score ~ age_years, data = .)  # TRICKERY
    tidy(model) %>%                                       # Extract coefficients
      filter(term == "age_years") %>%                    # Keep the slope
      select(slope = estimate)                          # Rename "slope"
  }) %>%
  ungroup()                                            

# 0--0--0--0--0--0--0--0--0--0//
# 3. FIND RANGE! OF SLOPES
# 0--0--0--0--0--0--0--0--0--0//

# Calculate range --> (min-max)
slope_range <- range(trajectories$slope, na.rm = TRUE)
 

cat("\n=== RANGE OF SLOPES ===\n")
cat("Minimum slope:", slope_range[1], "\n")
cat("Maximum slope:", slope_range[2], "\n")
cat("Range (difference):", diff(slope_range), "\n\n")


# Distribution summary
cat("Slope distribution:\n")
print(summary(trajectories$slope))

# 0--0--0--0--0--0--0--0--0--0--0--0//
# 4. EXTRA CREDIT: CALCULATE Z-SCORES
# 0--0--0--0--0--0--0--0--0--0--0--0//
# Calculating
# The Z-score = (x - mean) / SD (standard deviation)
trajectories <- trajectories %>%
  mutate(
    slope_z_score = (slope - mean(slope, na.rm = TRUE)) / sd(slope, na.rm = TRUE)
  )

cat("\n=== Z-SCORES CALCULATED ===\n")
print(summary(trajectories$slope_z_score))


# 0--0--0--0--0--0--0--0--0--0//
# 5. SAVE RESULTS
# 0--0--0--0--0--0--0--0--0--0//

# Save trajectories to CSV
output_file <- paste0(data_path, "PLE_trajectories_with_zscores.csv")
write.csv(trajectories, output_file, row.names = FALSE)
cat("\n=== RESULTS SAVED ===\n")
cat("Output file:", output_file, "\n")



#done(?)



