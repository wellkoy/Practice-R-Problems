#############################
# BASH_Practice_Problem_3.sh
# PATH: ~/Desktop/Sandbox/Bash_PP_3/BASH_Practice_Problem_3.sh
# Design: Robert Toms
# Author: Cat Koy
#############################

###### Scenario ######
# You have a list of nifti filenames in nifti_names.txt.
# You want to make BIDS-compliant directories for each scan, with a text file called "filename.txt" in each, that contains the .nii filename.
# 
# For Example:
# 
# sub-01234567
# 	ses-00A
#		filename.txt (contains 1 line that says "sub-01234567_ses-00A_run-01_T1w.nii")
# 	ses-02A
# 		filename.txt (contains 1 line that says "sub-01234567_ses-02A_run-01_T1w.nii")
# sub-ABCDEFGH
# 	ses-00A
#		filename.txt (contains 1 line that says "sub-ABCDEFGH_ses-00A_run-01_T1w.nii")
# 	ses-04A
# 		filename.txt (contains 1 line that says "sub-ABCDEFGH_ses-04A_run-01_T1w.nii")
# 
# To do this, you need to:
# 1) Make a directory to house all of these directories and files, and navigate into it
# 2) Iterate through the lines/filenames in the text file
# 3) Separate out the Subject ID and session numbers
# 4) Make the appropriate directories and files, navigating in and out as needed in your "for" loop(s)
# 5) Echo/insert checks as you go so you can check that everything is working as it should.
# 6) Add comments describing everything your code is doing

### Good Luck!
#!/bin/bash

# Create main directory + navigate to it
echo "0--0--0--0--0--0--0--0--0--0--0--0--0"
echo "Step 1: Setting up main directory"
echo "0--0--0--0--0--0--0--0--0--0--0--0--0"
echo "Creating main directory: BIDS_structure"
mkdir -p BIDS_structure
cd BIDS_structure
echo "✓ Successfully created and navigated to: $(pwd)"
echo ""

# Loop through every line
echo "0--0--0--0--0--0--0--0--0--0--0--0--0"
echo "Step 2: Processing nifti filenames"
echo "0--0--0--0--0--0--0--0--0--0--0--0--0"

file_count=0     #set var.

while read -r filename; do
  
  # Increment counter
  ((file_count++))
  
  echo "[$file_count] Processing: $filename"
  
  #  Extract subject ID and session
  subject_id=$(echo "$filename" | cut -d'_' -f1)
  session=$(echo "$filename" | cut -d'_' -f2)
  
  echo "    → Extracted subject: $subject_id"
  echo "    → Extracted session: $session"
  
  # Create directory structure
  echo "    → Creating directory: $subject_id/$session/"
  mkdir -p "$subject_id/$session"
  
  # Create filename.txt
  echo "    → Writing filename to: $subject_id/$session/filename.txt"
  echo "$filename" > "$subject_id/$session/filename.txt"
  
  echo "    ✓ Done!"
  echo ""
  
done < ../nifti_names.txt

# Summary
echo "0--0--0--0--0--0--0--0--0--0--0--0--0"
echo "Step 3: Verification"
echo "=0--0--0--0--0--0--0--0--0--0--0--0--0"
echo "Total files processed: $file_count"
echo ""
echo "Directory structure created:"
ls -R


#output




