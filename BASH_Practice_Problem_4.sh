#############################
# BASH_Practice_Problem_4_Solution.sh
# PATH: ~/Desktop/Sandbox/Bash_PP_4/BASH_Practice_Problem_4_Solution.sh
# Design: Robert Toms
# Author: Cat Koy
#############################

###### Scenario ######
# You have a tarball called tarball.tar.
# You want to make a csv that lists the number of sessions each subject has.
# 
# Example Data Structure:
# 
# tarball/
#	sub-01234567
# 		sessions.txt (contains 1 line per session)
# 	sub-ABCDEFGH
# 		sessions.txt (contains 1 line per session)
# 
# 
# To do this, you may need to:
# 1) Untar the tarball
# 2) Make an output csv
# 3) Find the subject ID names
# 4) Enter each directory, read the contents of the file, and write it into the output file
# 5) Count the number of subjects and echo it into the terminal
# 6) Echo/insert checks as you go so you can check that everything is working as it should.
# 7) Add comments describing everything your code is doing

# Extra Credit for 0 points: Make another csv listing the number of sessions each subject has

### Good Luck! (WAHHHHHHHHHH)

#!/bin/bash

# 1) Untar the tarball............. erm.......
echo "Untarring tarball..."
tar -xf tarball.tar
echo "Untarring complete!"

# 2) Make an output CSV with a header row
echo "subject_id,n_sessions" > session_counts.csv
echo "Output CSV created!"

# 3 & 4) Find each subject, enter their directory, read sessions.txt, write to CSV
echo "Processing subjects..."  #this is so silly
for subject_dir in tarball/sub-*/; do

    # Extract just the subject ID from the folder path
    subject_id=$(basename $subject_dir)

    # Count the number of lines in sessions.txt = number of sessions
    n_sessions=$(wc -l < $subject_dir/sessions.txt)

    # Write subject ID and session count to CSV
    echo "$subject_id,$n_sessions" >> session_counts.csv

    # Check: print each subject as it's processed
    echo "Processed $subject_id -- $n_sessions sessions"

done

# 5) Count and echo total number of subjects
n_subjects=$(ls -d tarball/sub-*/ | wc -l)
echo "Done! Processed $n_subjects subjects total."
echo "Results saved to session_counts.csv"

#420




