library(tidyverse)


#enter data step 1
sourcepath <- "/Users/ckoy/Downloads/"
pds_data <- read_tsv(paste0(sourcepath, "ph_y_pds.tsv"))
# See the dimensions 
dim(pds_data)

# See the column names 
colnames(pds_data)

# See the first few rows 
head(pds_data)

# Check the menarche column Step 2 (isolate)
pds_data %>%
  select(ph_y_pds__f_002__04) %>%
  table()

#set all 'n/a', "Not Sure", and "Refuse to Answer" responses to NA
pds_clean <- pds_data %>%
  select(participant_id, session_id, ph_y_pds__f_002__04) %>%
  mutate(menarche_status = if_else(ph_y_pds__f_002__04 == "n/a", NA_character_, ph_y_pds__f_002__04)) %>%
  mutate(menarche_status = if_else(menarche_status == "777", NA_character_, menarche_status)) %>%
  mutate(menarche_status = if_else(menarche_status == "999", NA_character_, menarche_status))

#convert to numeric type
pds_clean <- pds_clean %>%
  mutate(menarche_status = if_else(menarche_status == "0", 0, NA_real_)) %>%
  mutate(menarche_status = if_else(ph_y_pds__f_002__04 == "1", 1, menarche_status))

#human readable
pds_final <- pds_clean %>%
  rename(Participant_ID = participant_id,
         Session_ID = session_id,
         Original_Response = ph_y_pds__f_002__04,
         Menarche_Status = menarche_status)
#check
head(pds_final)

#cv save
write.csv(pds_final, paste0(sourcepath, "post_menarche_count.csv"), row.names = FALSE)
