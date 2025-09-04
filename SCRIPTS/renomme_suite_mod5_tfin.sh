#!/bin/bash
DIR_HERE=$(pwd)
echo $DIR_HERE
let "a=0"; #nb de snapshots total
dirlist=$(ls -d tfin_*)
sortedlist=$(for d in $dirlist ; do echo ${d#tfin_} ; done |sort -n)
for t in $sortedlist ; do 
        echo '-----'
	echo tfin_$t ;
        echo '-----'
	cd tfin_$t
	let "b=0" #nb de snapshots local
	for fichier_unique in $(ls suite_ns_S000_I* | sort -n); do #remplacer toto par suite_maxwell_S000_*
		#un fichier unique par I00n
		let "b=b+5" #on a trouvé un snapshot local
		echo $b
		let "a=a+1" ; #on a trouvé un snapshot global
		echo $a ;
		extension=$(echo "$fichier_unique" | sed 's/suite_ns_S000_//') #pour trouver tous les fichiers du snapshot
		echo $extension
		for fichier_generique in $(ls *$extension); do
 		echo "$fichier_generique" 
		if (($a<10)); then
                   if (($b<10));then
			echo "$fichier_generique" | sed "s/I00$b/I00$a/"; #on renomme avec le  numéro du snapshot global
			cp "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/I00$b/I00$a/")
                   else
                        echo "$fichier_generique" | sed "s/I0$b/I00$a/" ; 
                        cp "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/I0$b/I00$a/")
                   fi
		fi
		if (($a>=10)); then
                   if (($b<10));then
			echo "$fichier_generique" | sed "s/I00$b/I0$a/" ; #| sed 's/I00/I0/'; #on renomme avec le  numéro du snapshot global
			cp "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/I00$b/I0$a/")
#		cp "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/$b/$a/" | sed 's/I00/I0/')
                   else
                        echo "$fichier_generique" | sed "s/I0$b/I0$a/" ; #| sed 's/I00/I0/'; #on renomme avec le  numéro du snapshot global
                        cp "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/I0$b/I0$a/")
                   fi
		fi
		done
	done
	cd $DIR_HERE
done
