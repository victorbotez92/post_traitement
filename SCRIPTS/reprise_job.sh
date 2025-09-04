#!/bin/bash
nb_jobs=2
#mkdir tfin_1
cd tfin_1
#cp ../job.sh .
#sed -i "s/tfin__/tfin_0/" job.sh
JID_JOB=$(sbatch  job.sh | cut -d " " -f 4)
for ((i = 1 ; i < nb_jobs ; i++)) ; do
   let "j=i+1"
   cd ..
#  mkdir "tfin_$j"
   cd "tfin_$j"
#  cp ../job.sh .
#  sed -i "s/tfin__/tfin_$i/" job.sh
   JID_JOB=$(sbatch --dependency=afterok:"$JID_JOB" --kill-on-invalid-dep=yes job.sh | cut -d " " -f 4)
done

