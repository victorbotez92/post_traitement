#!/bin/bash

#filename="data"

dirhere=$(pwd)


echo "RUN DIRECTORY : "$dirhere

Nmax=15 #19 #15
#/gpfswork/rech/nor/rnor522/MY_APPLICATIONS_SFEMaNS_v5.1/MPR_MONOFLUID/real_D/H_4cm_R_2cm/3D_J1p5e5_Bz1p5em2T/2S_20F_rect_0p0005_0p00025

#list_dir=$(find . -name "$filename" -exec dirname {} \; )

list_dir=$(ls -d tfin_*)
echo $list_dir

for dir_name in $list_dir
do 
   cd $dir_name
   echo $(pwd)
#  tar -xvf file_anemo_u.tar.gz
   list_anemo=$(ls anemometre_V*)
   for file in $list_anemo
   do 
      sed -e '/#/d' $file > toto
      mv toto  $file
   done

   cd $dirhere

done

      sortedlist=$(for d in $list_dir ; do echo ${d#tfin_} ; done |sort -n)
      for t in $sortedlist ; do
        for ((N=0;N<=Nmax;N+=1))
          do
             cat tfin_$t/anemometre_V_0_$[N] >> BILAN_anemo/anemometre_V_0_$[N]
             cat tfin_$t/anemometre_V_1_$[N] >> BILAN_anemo/anemometre_V_1_$[N]
#            cat tfin_$t/anemometre_V_2_$[N] >> BILAN_anemo/anemometre_V_2_$[N]
#            cat tfin_$t/anemometre_V_3_$[N] >> BILAN_anemo/anemometre_V_3_$[N]
#            cat tfin_$t/anemometre_V_4_$[N] >> BILAN_anemo/anemometre_V_4_$[N]
#            cat tfin_$t/anemometre_V_5_$[N] >> BILAN_anemo/anemometre_V_5_$[N]
#            cat tfin_$t/anemometre_V_6_$[N] >> BILAN_anemo/anemometre_V_6_$[N]
#            cat tfin_$t/anemometre_V_7_$[N] >> BILAN_anemo/anemometre_V_7_$[N]
          done
      done
exit

