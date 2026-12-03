#############################
# BASH_Practice_Problem_2.sh
# PATH: ~/Desktop/Sandbox/Bash_PP_2/BASH_Practice_Problem_2.sh
# Design: Robert Toms
# Author: Cat Koy
#############################

###### Scenario ######
# You have a list of nifti filenames in nifti_names.txt.
# You want to know how many scans you have for each timepoint -- sessions 0, 2, 3, 4, and 6.
# To do this, you need to:
# 1) Instantiate variables to count each session
# 2) Iterate through the lines/filenames in the text file
# 3) Separate out the session numbers, and increment up the appropriate counting variable
# 4) Echo as you go so you can check that everything is working as it should, and echo the final counts at the end.

### Good Luck!


# Step 1: Instantiate counting variables for each session
session_0=0
session_2=0
session_3=0
session_4=0
session_6=0

# Step 2: Read through the file line by line
while IFS= read -r file; do
    
    # Echo the current file being processed
    echo "Processing: $file"
    
    # Step 3: Extract the session number from the file
    session=$(echo "$file" | grep -o 'ses-[0-9][0-9]' | cut -d'-' -f2)
    
    # Convert 00 -> 0, 02 -> 2, etc.
    session=$((10#$session))
    
    echo "  Session detected: $session"
    
    # Step 4: Increment the appropriate counter
    case $session in
        0)
            ((session_0++))
            ;;
        2)
            ((session_2++))
            ;;
        3)
            ((session_3++))
            ;;
        4)
            ((session_4++))
            ;;
        6)
            ((session_6++))
            ;;
        *)
            echo "  Warning: Unknown session number $session"
            ;;
    esac
    
done < nifti_names.txt

# Step 5: Echo the final counts
echo ""
echo "===== Final Session Counts ====="
echo "Session 0: $session_0 scans"
echo "Session 2: $session_2 scans"
echo "Session 3: $session_3 scans"
echo "Session 4: $session_4 scans"
echo "Session 6: $session_6 scans"
echo "================================"

#done prolly
