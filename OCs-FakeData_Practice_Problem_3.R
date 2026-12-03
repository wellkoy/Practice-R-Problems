###################
# OCs-FakeData_Practice_Problem_3.R
# Design: Robert Toms
# Author: Catherine Koy
###################

#####################
# SCENARIO:
# You're working on your SRP project, looking at the relationship between Obstetric Complications on psychotic outcomes.
# You need to use extant evidence to count and categorize the OCs that have been experienced by your subjects.

####### Your mission, should you shoose to accept it: #########
# - Use this fake dataset: Fake_OC_data.csv
# - its data dictionary
# - this provided paper detailing OCs associated with psychotic outcomes:
#             https://academic.oup.com/schizophreniabulletin/article/34/6/1083/1939509#29826173
# - to categorize and count Obstetric Complications.

####### TIPS
# Make Yes = 1/No = 0 flags for items and categories

######## REMEMBER TO MAINTAIN BEST PRACTICES
# - set a data path that can be easily swapped out if someone wants to use your code
# - comment sufficiently so readers understand what you're doing and why
# - break it into sections, if need be
# - rename things so they're human-readable
# - try not to vibe code, since this is a learning experience. That's like hiring a translator when the goal is to learn a new language.

############# START YOUR WORK BELOW #######################

#ask about access to article
#check if data should be loaded differently

# Load data
data_path <- "/Users/ckoy/Downloads/"
obstetric_data <- read.csv(paste0(data_path, 'Fake_OC_data.csv'))

# check if data loaded right
head(obstetric_data)

# make hypoxia flag -  oxygen problems
obstetric_data$hypoxia_flag <- ifelse(
  obstetric_data$ph_p_dhx__birth_002==1 | obstetric_data$ph_p_dhx__med_002==1 | 
    obstetric_data$ph_p_dhx__med_003==1 | obstetric_data$ph_p_dhx__med_014==1 |
    obstetric_data$ph_p_dhx__birth_003==1 | obstetric_data$ph_p_dhx__birth_005==1 | 
    obstetric_data$ph_p_dhx__birth_008==1, 
  1, 0
)

# maternal infection flag
obstetric_data$maternal_infection_flag <- ifelse(
  obstetric_data$ph_p_dhx__med_006 == 1 | obstetric_data$ph_p_dhx__med_008 == 1,
  1, 
  0
)

# maternal stress flag
obstetric_data$maternal_stress_flag <- ifelse(obstetric_data$ph_p_dhx_006 == 1, 1, 0)

# any OC flag
obstetric_data$any_oc_flag <- ifelse(
  obstetric_data$hypoxia_flag == 1 | obstetric_data$maternal_infection_flag == 1 | 
    obstetric_data$maternal_stress_flag == 1, 
  1, 0
)

# count hypoxia complications
obstetric_data$hypoxia_count <- obstetric_data$ph_p_dhx__birth_002 + obstetric_data$ph_p_dhx__med_002 + 
  obstetric_data$ph_p_dhx__med_003 + obstetric_data$ph_p_dhx__med_014 + 
  obstetric_data$ph_p_dhx__birth_003 + obstetric_data$ph_p_dhx__birth_005 + 
  obstetric_data$ph_p_dhx__birth_008

# count infections
obstetric_data$maternal_infection_count <- obstetric_data$ph_p_dhx__med_006 + obstetric_data$ph_p_dhx__med_008

# count stress events``
obstetric_data$maternal_stress_count <- obstetric_data$ph_p_dhx_006

# total count
obstetric_data$total_oc_count <- obstetric_data$hypoxia_count + obstetric_data$maternal_infection_count + 
  obstetric_data$maternal_stress_count

# check the results
table(obstetric_data$hypoxia_flag)
table(obstetric_data$maternal_infection_flag)
table(obstetric_data$maternal_stress_flag)
table(obstetric_data$any_oc_flag)
table(obstetric_data$total_oc_count)

# save file
write.csv(obstetric_data, "/Users/ckoy/Desktop/Fake_OC_data_categorized.csv", row.names=FALSE)
