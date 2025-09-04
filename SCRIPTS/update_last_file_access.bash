#!/usr/bin/bash
###############################################################################
#
# Update the last access time for files in a specified directory tree
# Prevent any automatic purge
#
# Author : Yann Fraigneau, april 2023 - yann.fraignneau@lisn.fr
#
###############################################################################

#--- Define the Tree to explore

directory=/gpfsscratch/rech/nor/commun/MY_APPLICATIONS_SFEMaNS_v5.3/suites_to_bins/VK_TM87_PDF_DR_RE_6d3_ANTI_CONTRA_TM87_DNS_nolidlayer_fine
#directory=/ccc/scratch/cont003/gen0326/gen0326/DATA/SmoothRB/SS_1e10_Ly0p5

#--- Functions :

   CheckDate () {
   varo=$(find $directory -type f |xargs  stat --format=%x+%n | sort | head -n 1)
   varn=$(find $directory -type f |xargs  stat --format=%x+%n | sort | tail -n 1)
   IFS='+' 
   read -r -a arro <<< "$varo"
   read -r -a arrn <<< "$varn"
   
   echo ""
   echo "-------------------------------------"
   echo "From this directory  : $directory"
   echo ""
   echo " - Oldest file found : ${arro[-1]}"
   echo " - Last access time  : ${arro[0]}"
   echo ""
   echo " - Newest file found : ${arrn[-1]}"
   echo " - Last access time  : ${arrn[0]}"
   echo "-------------------------------------"
   echo ""
   
     }
   
   #--- Main :

   #--- Check the oldest and newest access time

   echo ""
   echo "* Check the current access time "
   echo ""
   CheckDate 

   echo "Update the time access of files in $directory ..."
   find $directory -type f |xargs touch -ac
   ##find $directory -type f  |xargs ls -l
   echo ""

   echo "Update OK - Check the new access time "
   echo ""
   CheckDate 

