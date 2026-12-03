###################
# ABCD_Practice_Problem_1.R
# Design: Robert Toms
# Author: <Cat Koy>
###################

#####################
# SCENARIO:
# We're trying to provide our colleagues with ABCD resting state fMRI connectivity between the cerebellum 
# and the various networks of the brain, so that they can pick and choose which networks they want to use.
# We know that there is a ABCD 6.0 spreadsheet -- mr_y_rsfmri__corr__gpnet__aseg.tsv -- that has
# Gordon Network mean Correlation Coefficients (how correlated activity is between two areas of interest during the resting state, 
# google it for more info if you're curious) that we can use.

####### Your mission, should you shoose to accept it: #########
# - Use this ABCD 6.0 dataset from the OneDrive: mr_y_rsfmri__corr__gpnet__aseg.tsv
# - and the ABCD 6.0 data dictionary
# - to isolate all the columns relevant to the cerebellum (and the subject/visit identifiers)
# - and average the correlation coefficients for the left and right hemispheres for each region.
# - Exclude the Sensorimotor Hand network data and the Cingulo-Opercular network data for the purposes of this exercise.
# - Our colleagues may want to use hemisphere specific columns, so please keep them in-- but have the averages come first in your output.
# oh, and make sure all the column names are human-readable, before you write it to a csv file.

####### TIPS
# These "dplyr" (that's a hint) functions will come in handy, and you may need to use them multiple times:
# select()
# mutate()
# rename()

############# START YOUR WORK BELOW #######################
################### GOOD LUCK #############################
#enter libraries
library(dplyr)
library(readr)
library(lubridate)

#enter data
sourcepath <- "/Users/ckoy/Downloads/"
data <- read_tsv(paste0(sourcepath, "mr_y_rsfmri__corr__gpnet__aseg.tsv"))

#select columns and identifiers
data_cereb <- data %>%
  select(participant_id, session_id, contains("cbc"))

#exclusion
data_cereb <- data_cereb %>%
  select(-contains("smh"), -contains("cio"))

#average
data_cereb <- data_cereb %>%
  mutate(
    mr_y_rsfmri__corr__gpnet__aseg__aud__cbc__avg_mean = (mr_y_rsfmri__corr__gpnet__aseg__aud__cbc__lh_mean + mr_y_rsfmri__corr__gpnet__aseg__aud__cbc__rh_mean) / 2,
    mr_y_rsfmri__corr__gpnet__aseg__cip__cbc__avg_mean = (mr_y_rsfmri__corr__gpnet__aseg__cip__cbc__lh_mean + mr_y_rsfmri__corr__gpnet__aseg__cip__cbc__rh_mean) / 2,
    mr_y_rsfmri__corr__gpnet__aseg__def__cbc__avg_mean = (mr_y_rsfmri__corr__gpnet__aseg__def__cbc__lh_mean + mr_y_rsfmri__corr__gpnet__aseg__def__cbc__rh_mean) / 2,
    mr_y_rsfmri__corr__gpnet__aseg__doa__cbc__avg_mean = (mr_y_rsfmri__corr__gpnet__aseg__doa__cbc__lh_mean + mr_y_rsfmri__corr__gpnet__aseg__doa__cbc__rh_mean) / 2,
    mr_y_rsfmri__corr__gpnet__aseg__frp__cbc__avg_mean = (mr_y_rsfmri__corr__gpnet__aseg__frp__cbc__lh_mean + mr_y_rsfmri__corr__gpnet__aseg__frp__cbc__rh_mean) / 2,
    mr_y_rsfmri__corr__gpnet__aseg__non__cbc__avg_mean = (mr_y_rsfmri__corr__gpnet__aseg__non__cbc__lh_mean + mr_y_rsfmri__corr__gpnet__aseg__non__cbc__rh_mean) / 2,
    mr_y_rsfmri__corr__gpnet__aseg__ret__cbc__avg_mean = (mr_y_rsfmri__corr__gpnet__aseg__ret__cbc__lh_mean + mr_y_rsfmri__corr__gpnet__aseg__ret__cbc__rh_mean) / 2,
    mr_y_rsfmri__corr__gpnet__aseg__sal__cbc__avg_mean = (mr_y_rsfmri__corr__gpnet__aseg__sal__cbc__lh_mean + mr_y_rsfmri__corr__gpnet__aseg__sal__cbc__rh_mean) / 2,
    mr_y_rsfmri__corr__gpnet__aseg__smm__cbc__avg_mean = (mr_y_rsfmri__corr__gpnet__aseg__smm__cbc__lh_mean + mr_y_rsfmri__corr__gpnet__aseg__smm__cbc__rh_mean) / 2,
    mr_y_rsfmri__corr__gpnet__aseg__vea__cbc__avg_mean = (mr_y_rsfmri__corr__gpnet__aseg__vea__cbc__lh_mean + mr_y_rsfmri__corr__gpnet__aseg__vea__cbc__rh_mean) / 2,
    mr_y_rsfmri__corr__gpnet__aseg__vis__cbc__avg_mean = (mr_y_rsfmri__corr__gpnet__aseg__vis__cbc__lh_mean + mr_y_rsfmri__corr__gpnet__aseg__vis__cbc__rh_mean) / 2
  )

#reorder averages
data_cereb <- data_cereb %>%
  select(participant_id, session_id, 
         contains("avg"), 
         contains("lh"), 
         contains("rh"))

#human readable
data_cereb <- data_cereb %>%
  rename(
    `Participant ID` = participant_id,
    `Session ID` = session_id,
    # Average columns
    `Auditory Cerebellum Average` = mr_y_rsfmri__corr__gpnet__aseg__aud__cbc__avg_mean,
    `Cingulo Parietal Cerebellum Average` = mr_y_rsfmri__corr__gpnet__aseg__cip__cbc__avg_mean,
    `Default Cerebellum Average` = mr_y_rsfmri__corr__gpnet__aseg__def__cbc__avg_mean,
    `Dorsal Attention Cerebellum Average` = mr_y_rsfmri__corr__gpnet__aseg__doa__cbc__avg_mean,
    `Fronto Parietal Cerebellum Average` = mr_y_rsfmri__corr__gpnet__aseg__frp__cbc__avg_mean,
    `None Cerebellum Average` = mr_y_rsfmri__corr__gpnet__aseg__non__cbc__avg_mean,
    `Retrosplenial Cerebellum Average` = mr_y_rsfmri__corr__gpnet__aseg__ret__cbc__avg_mean,
    `Salience Cerebellum Average` = mr_y_rsfmri__corr__gpnet__aseg__sal__cbc__avg_mean,
    `Sensorimotor Mouth Cerebellum Average` = mr_y_rsfmri__corr__gpnet__aseg__smm__cbc__avg_mean,
    `Ventral Attention Cerebellum Average` = mr_y_rsfmri__corr__gpnet__aseg__vea__cbc__avg_mean,
    `Visual Cerebellum Average` = mr_y_rsfmri__corr__gpnet__aseg__vis__cbc__avg_mean,
    # Left hemisphere columns
    `Auditory Cerebellum Left` = mr_y_rsfmri__corr__gpnet__aseg__aud__cbc__lh_mean,
    `Cingulo Parietal Cerebellum Left` = mr_y_rsfmri__corr__gpnet__aseg__cip__cbc__lh_mean,
    `Default Cerebellum Left` = mr_y_rsfmri__corr__gpnet__aseg__def__cbc__lh_mean,
    `Dorsal Attention Cerebellum Left` = mr_y_rsfmri__corr__gpnet__aseg__doa__cbc__lh_mean,
    `Fronto Parietal Cerebellum Left` = mr_y_rsfmri__corr__gpnet__aseg__frp__cbc__lh_mean,
    `None Cerebellum Left` = mr_y_rsfmri__corr__gpnet__aseg__non__cbc__lh_mean,
    `Retrosplenial Cerebellum Left` = mr_y_rsfmri__corr__gpnet__aseg__ret__cbc__lh_mean,
    `Salience Cerebellum Left` = mr_y_rsfmri__corr__gpnet__aseg__sal__cbc__lh_mean,
    `Sensorimotor Mouth Cerebellum Left` = mr_y_rsfmri__corr__gpnet__aseg__smm__cbc__lh_mean,
    `Ventral Attention Cerebellum Left` = mr_y_rsfmri__corr__gpnet__aseg__vea__cbc__lh_mean,
    `Visual Cerebellum Left` = mr_y_rsfmri__corr__gpnet__aseg__vis__cbc__lh_mean,
    # Right hemisphere columns
    `Auditory Cerebellum Right` = mr_y_rsfmri__corr__gpnet__aseg__aud__cbc__rh_mean,
    `Cingulo Parietal Cerebellum Right` = mr_y_rsfmri__corr__gpnet__aseg__cip__cbc__rh_mean,
    `Default Cerebellum Right` = mr_y_rsfmri__corr__gpnet__aseg__def__cbc__rh_mean,
    `Dorsal Attention Cerebellum Right` = mr_y_rsfmri__corr__gpnet__aseg__doa__cbc__rh_mean,
    `Fronto Parietal Cerebellum Right` = mr_y_rsfmri__corr__gpnet__aseg__frp__cbc__rh_mean,
    `None Cerebellum Right` = mr_y_rsfmri__corr__gpnet__aseg__non__cbc__rh_mean,
    `Retrosplenial Cerebellum Right` = mr_y_rsfmri__corr__gpnet__aseg__ret__cbc__rh_mean,
    `Salience Cerebellum Right` = mr_y_rsfmri__corr__gpnet__aseg__sal__cbc__rh_mean,
    `Sensorimotor Mouth Cerebellum Right` = mr_y_rsfmri__corr__gpnet__aseg__smm__cbc__rh_mean,
    `Ventral Attention Cerebellum Right` = mr_y_rsfmri__corr__gpnet__aseg__vea__cbc__rh_mean,
    `Visual Cerebellum Right` = mr_y_rsfmri__corr__gpnet__aseg__vis__cbc__rh_mean
  )

#################
# IN THE BELOW CODE BLOCK
# Export to CSV
#################

write_csv(pubertal_timing, paste0(derivative_data, "ABCD_resting_state_fMRI_connectivity"))

