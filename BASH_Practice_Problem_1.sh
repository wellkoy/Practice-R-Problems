#############################
# BASH_Practice_Problem_1.sh
# PATH: ~/Desktop/Sandbox/BASH_Practice_Problem_1.sh
# Design: Robert Toms
# Author: Cat Ko
#############################

###### Scenario ######
# You are building an automated pipeline to run subjects through FreeSurfer's recon-all command.
# You are going to parallelize it, meaning that you will run multiple subjects at the same time.
# To do this, you need to:
# 1) Create a txt file
# 2) Iterate through the subjects
# 3) Write the correct "recon-all" command for each subject on a new line in that txt file.
# 
# For the purposes of this exercise, just make the .nii filename the subject ID + .nii
# For example: Subject ID = sub-0BVP2PTD, Nifti file = sub-0BVP2PTD.nii
# 
# If you need a FreeSurfer refresher: https://andysbrainbook.readthedocs.io/en/latest/FreeSurfer/FS_ShortCourse/FS_03_ReconAll.html
# 

# These are the subjects you will need to iterate through:
subjects="sub-0BVP2PTD"$'\n'"sub-0MCARYLD"$'\n'"sub-0WELU60J"$'\n'"sub-0X02CUCY"$'\n'"sub-0XFVW4LF"$'\n'"sub-16GY1RE8"$'\n'"sub-1BR989ED"$'\n'"sub-2XAHZZ2A"$'\n'

### Good Luck!

echo "" > recon_commands.txt
for subject in $subjects
do
echo "recon-all -s $subject -i $subject.nii -all" >> recon_commands.txt
echo "recon-all -s $subject -i $subject.nii -all"
done
