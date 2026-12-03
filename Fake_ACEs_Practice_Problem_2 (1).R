###################
# ACES-FakeData_Practice_Problem_2.R
# Design: Robert Toms
# Author: Cat
###################

#####################
# SCENARIO:
# You're working on your SRP project, and you need to figure out how many ACES categories each subject has experienced.

####### Your mission, should you choose to accept it: #########
# - Use this fake dataset: Fake_ACEs_data.csv
# - its data dictionary
# - the CDC guidance for ACEs: https://www.cdc.gov/violenceprevention/aces/about.html
# - and potentially the paper it's based on: https://doi.org/10.1016/s0749-3797(98)00017-8
# - to categorize traumatic experiences into the appropriate ACES categories.
# Once you've done that, group the subjects by 0 ACEs, 1-3 ACEs, and 4+ ACEs, and get counts of how many people are in each group.

####### TIPS
# Make Yes = 1/No = 0 flags for items and categories
# side note: For the parental monitoring in the ACEs, a report of 3 or below counts as an ACE
######## REMEMBER TO MAINTAIN BEST PRACTICES
# - set a data path that can be easily swapped out if someone wants to use your code
# - comment sufficiently so readers understand what you're doing and why
# - break it into sections, if need be
# - rename things so they're human-readable
# - try not to vibe code, since this is a learning experience. That's like hiring a translator when the goal is to learn a new language.

############# START YOUR WORK BELOW #######################
################### GOOD LUCK #############################

# Load data
data_path <- "/Users/ckoy/Downloads/"
aces_data <- read.csv(paste0(data_path, 'Fake_ACEs_data.csv'))


# check if   loaded
head(aces_data)

# Physical abuse flag 
aces_data$physical_abuse <- ifelse(aces_data$ksads_ptsd_raw_764_p==1 | aces_data$ksads_ptsd_raw_765_p==1, 1, 0)

# emotional abuse flag
aces_data$emotional_abuse <- ifelse(aces_data$ksads_ptsd_raw_762_p==1 | aces_data$ksads_ptsd_raw_763_p==1, 1, 0)

# sexual abuseflag
aces_data$sexual_abuse <- ifelse(
  aces_data$ksads_ptsd_raw_767_p == 1 | aces_data$ksads_ptsd_raw_768_p == 1,
  1, 0
)

# physical neglect  3-below flag
aces_data$physical_neglect <- ifelse(aces_data$parent_monitor_q1_y <= 3 | aces_data$parent_monitor_q3_y <= 3, 1, 0)

# emotional neglect
aces_data$emotional_neglect <- ifelse(aces_data$crpbi_parent4_y==1, 1, 0)

# witnessed violence in home
aces_data$mother_treated_violently <- ifelse(
  aces_data$ksads_ptsd_raw_766_p==1 | aces_data$fam_enviro6_p==1 | aces_data$fes_youth_q6==1,
  1, 
  0
)




# substance abuse in family
aces_data$substance_abuse <- ifelse(aces_data$famhx_4_p == 1, 1, 0)

# mental illness: suicide/depression
aces_data$mental_illness <- ifelse(
  aces_data$fam_history_q13a_suicide==1 | aces_data$fam_history_q13d_suicide==1 | 
    aces_data$fam_history_q6a_depression==1 | aces_data$fam_history_q6d_depression==1,
  1, 0
)


# parental separation/divorce
aces_data$parental_separation <- ifelse(aces_data$parent_divorcedseparateddead==1, 1, 0)

# incarceration
aces_data$incarcerated_member <- ifelse(aces_data$fam_history_q9a_trouble==1 | aces_data$fam_history_q9d_trouble==1, 1, 0)

# total aces score
aces_data$total_aces <- aces_data$physical_abuse + aces_data$emotional_abuse + aces_data$sexual_abuse + aces_data$physical_neglect + aces_data$emotional_neglect + aces_data$mother_treated_violently + aces_data$substance_abuse + aces_data$mental_illness + aces_data$parental_separation + aces_data$incarcerated_member

# group into categories
aces_data$ace_group <- ifelse(aces_data$total_aces==0, "0_ACEs",
                              ifelse(aces_data$total_aces>=1 & aces_data$total_aces<=3, "1-3_ACEs", "4+_ACEs"))

# check the results
table(aces_data$ace_group)

# save
write.csv(aces_data, paste0(data_path, "Fake_ACEs_data_categorized.csv"), row.names=FALSE)



