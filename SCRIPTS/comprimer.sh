#!/bin/bash
#SBATCH --job-name=tar # nom du job
#SBATCH --partition=archive       # Nom d'une partition pour une exécution cpu
##############SBATCH --qos=qos_cpu-dev ####for testing
#SBATCH -A nor@cpu
#SBATCH --ntasks=1  # 2040          # Nombre total de processus MPI
#SBATCH --ntasks-per-node=1       # Nombre de processus MPI par noeud
#SBATCH --hint=nomultithread       # 1 processus MPI par coeur physique (pas d'hyperthreading)
#SBATCH --time=01:00:00            # Temps d’exécution maximum demande (HH:MM:SS)
#SBATCH --output=tar.%j  # Nom du fichier de sortie
#SBATCH --error=tar.%j   # Nom du fichier d'erreur (ici commun avec la sortie)
# /!\ Attention, la ligne suivante est trompeuse mais dans le vocabulaire
# de Slurm "multithread" fait bien référence à l'hyperthreading.

# on se place dans le répertoire de soumission

echo 'début'
date
for i in `seq 89 99`; do
tar -cf "Vel_Vort_n_nm1_it$i.tar" $(ls *"it_$i.vtu") && rm $(ls *"it_$i.vtu")
done;
echo 'FINI'
date
