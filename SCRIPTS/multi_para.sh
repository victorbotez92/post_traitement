#!/bin/bash
nb_jobs=10
JID_JOB=$(sbatch  job_para.slurm | cut -d " " -f 4)
for ((i = 1 ; i < nb_jobs ; i++)) ; do
   JID_JOB=$(sbatch --dependency=afterok:"$JID_JOB" --kill-on-invalid-dep=yes job_para.slurm | cut -d " " -f 4)
done

