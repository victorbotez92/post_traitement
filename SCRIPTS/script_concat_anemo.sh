#!/bin/bash

#filename="data"

dirhere=$(pwd)


echo "RUN DIRECTORY : "$dirhere

Nmax=191


list_dir=$(ls -d tfin*_192F)
echo $list_dir

      sortedlist=$(for d in $list_dir ; do echo ${d#tfin_} ; done |sort -n)
      for t in $sortedlist ; do
        for ((N=0;N<=Nmax;N+=1))
          do
#            cat tfin_$t/anemometre_V_0_$[N] >> BILAN_anemo/anemometre_V_0_$[N]
             cat tfin_$t/anemometre_V_1_$[N] >> BILAN_anemo/anemometre_V_1_$[N]
             cat tfin_$t/anemometre_V_2_$[N] >> BILAN_anemo/anemometre_V_2_$[N]
#            cat tfin_$t/anemometre_V_3_$[N] >> BILAN_anemo/anemometre_V_3_$[N]
#            cat tfin_$t/anemometre_V_4_$[N] >> BILAN_anemo/anemometre_V_4_$[N]
             cat tfin_$t/anemometre_V_5_$[N] >> BILAN_anemo/anemometre_V_5_$[N]
             cat tfin_$t/anemometre_V_6_$[N] >> BILAN_anemo/anemometre_V_6_$[N]
#            cat tfin_$t/anemometre_V_7_$[N] >> BILAN_anemo/anemometre_V_7_$[N]
          done
      done
      cd BILAN_anemo
      for FILE in anemometre_V_5*; do mv "$FILE" $(echo "$FILE" | sed 's/V_5/V_3/'); done
      for FILE in anemometre_V_6*; do mv "$FILE" $(echo "$FILE" | sed 's/V_6/V_0/'); done
exit

