#!/bin/sh
tail -n 1 fort.97  > toto1
#tail -n 3 fort.97  > toto1
tail -n 1 fort.99  > toto2
#tail -n 1 fort.667 > toto3
echo 'output : time_average_info_new'
~/POST_TRAITEMENT/HUGUES/lecture_ecriture_time_average_info_CN.out
\rm toto1
\rm toto2
#\rm toto3
echo '!!!!!  check new file  !!!!!'
cat time_average_info_new
echo '!!!!!!!!!!!  END  !!!!!!!!!!'
echo 'remember to copy time_average_info_new to ../tfin_/time_average_info'
