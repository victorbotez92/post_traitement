#!/bin/bash
DIR_HERE=$(pwd)
echo $DIR_HERE
let "a=0"; #nb de snapshots total
ls -d tfin_* | sort -n #tri des tfin
for dossier in $(ls -d tfin_* | sort -n); do 
	echo $dossier ;
	cd $dossier
	let "b=0" #nb de snapshots local
	for fichier_unique in $(ls suite_ns_S000_* | sort -n); do #remplacer toto par suite_maxwell_S000_*
		#un fichier unique par I00n
		let "b=b+1" #on a trouvé un snapshot local
		echo $b
		let "a=a+1" ; #on a trouvé un snapshot global
		echo $a ;
		extension=$(echo "$fichier_unique" | sed 's/suite_ns_S000_//') #pour trouver tous les fichiers du snapshot
		echo $extension
		for fichier_generique in $(ls *$extension); do
 		echo "$fichier_generique" 
		if (($a<10)); then
			echo "$fichier_generique" | sed "s/$b/$a/"; #on renomme avec le  numéro du snapshot global
			cp "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/$b/$a/")
		fi
		if (($a>=10)); then
			echo "$fichier_generique" | sed "s/$b/$a/" | sed 's/00/0/'; #on renomme avec le  numéro du snapshot global
			cp "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/$b/$a/" | sed 's/00/0/')
		fi
		done
	done
	cd $DIR_HERE
done
