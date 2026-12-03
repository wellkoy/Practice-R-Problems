###################
# PDS-FakeData_Practice_Problem_5.R
# Design: Robert Toms
# Author: Cat Koy
###################

#####################
# SCENARIO:
# You're analyzing pubertal onsets, and want to find the average age at which males and females experience "pubertal onset".
# You have been given this paper, and have been instructed to follow their best practices: pubmed.ncbi.nlm.nih.gov/41542154/
# 

####### Your mission, should you shoose to shaccept it: #########
# - Use this fake dataset: Fake_PDS_data.csv
# - its data dictionary
# - this provided paper containing information regarding how to calculate PDS Composite values
# - to calculate PDS Composite values, calculate Age at pubertal onset, and find the means for Males and Females.
# - You should also validity-check the data -- if someone's calculated age at pubertal onset is after their last interview, we can't confirm that age.
# - There is also 1 other small validity check you'll have to figure out on your own... teehee

####### TIPS
# You may need to do a little basic equation balancing.
# You'll need to find a slope and an intercept.

######## REMEMBER TO MAINTAIN BEST PRACTICES
# - set a data path that can be easily swapped out if someone wants to use your code
# - comment sufficiently so readers understand what you're doing and why
# - break it into sections, if need be
# - rename things so they're human-readable
# - try not to vibe code, since this is a learning experience. That's like hiring a translator when the goal is to learn a new language.

############# START YOUR WORK BELOW #######################
################### GOOD LUCK #############################

#Library input!!!!!
library(dplyr)

data_path <- "/Users/ckoy/Downloads/Fake_PDS_data.csv"

# 0--0--0--0--0--0--0--0--0--0//
# see it and switcharoo
# 0--0--0--0--0--0--0--0--0--0//

df <- read.csv(data_path) %>%
  mutate(menarche = case_when(menarche == 0 ~ 1, menarche == 1 ~ 4)) # match paper scale

# 0--0--0--0--0--0--0--0--0--0--0//
# count sets and null low counts
# 0--0--0--0--0--0--0--0--0--0--0//

df <- df %>%
  mutate(pds_composite = case_when(
    sex == "F" ~ rowMeans(cbind(height_growth, body_hair, skin_changes, thelarche, menarche), na.rm = TRUE),       # female items
    sex == "M" ~ rowMeans(cbind(height_growth, body_hair, skin_changes, voice_deepening, facial_hair), na.rm = TRUE) # male items
  )) %>%
  mutate(n_items = case_when(
    sex == "F" ~ rowSums(!is.na(cbind(height_growth, body_hair, skin_changes, thelarche, menarche))),        # not missing fe
    sex == "M" ~ rowSums(!is.na(cbind(height_growth, body_hair, skin_changes, voice_deepening, facial_hair))) #not missing ma
  ),
  pds_composite = ifelse(n_items < 4, NA, pds_composite)) # paper said null if  >4 items were answered

# 0--0--0--0--0--0//
# algebra time...
# 0--0--0--0--0--0//

onset_ages <- df %>%
  filter(!is.na(pds_composite)) %>%                 # drop some rows
  group_by(participant_id, sex) %>%                  # select 1 @ a time
  filter(n() >= 2) %>%                                # 2 time points to fit a line
  summarise(
    b0             = coef(lm(pds_composite ~ age))[1],   # intercept
    b1             = coef(lm(pds_composite ~ age))[2],    # slope 
    age_at_onset   = (2.0 - b0) / b1,                      # solve for age when PDS=2
    age_last_visit = max(age),                              # last visit
    .groups = "drop"
  )

#  0--0--0--0--0--0--0--0--0--0//
# Checking work + summary
#  0--0--0--0--0--0--0--0--0--0//

onset_ages %>%                                        # onset gotta be b4 last visit and slope= +
  filter(age_at_onset <= age_last_visit, b1 > 0) %>%   # separate summary for m/f
  group_by(sex) %>%                                     # valid participabts count
  summarise(n                 = n(),                     # mean onset age
            mean_age_at_onset = mean(age_at_onset),       # standard deviation ya know
            sd_age_at_onset   = sd(age_at_onset))          
# why r they equal tho...
# 0--0--0--0//
# Done!
# 0--0--0--0//

write.csv(onset_ages, "/Users/ckoy/Downloads/NewRprob.csv", row.names = FALSE)

