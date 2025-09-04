#!/bin/bash
DIR_HERE=$(pwd)
# BE CAREFULL, you need to copy all your suite_ns* in tfin_* on scratch BEFORE because they are erased via mv command!
echo $DIR_HERE
mkdir rep_all # create rep_all directory where all suite* will be copied
let "a=0"; #nb de snapshots total

# dirlist=$(ls -d tfin_*)
# sortedlist=$(for d in $dirlist ; do echo ${d#tfin_} ; done |sort -n)

sortedlist='11 12 13 14 15 16 17 18 19 20'
# tfin_11 tfin_12 tfin_13 tfin_14 tfin_15 tfin_16 tfin_17 tfin_18 tfin_19 tfin_20'

for t in $sortedlist ; do 
        echo '-----'
	echo tfin_$t ;
        echo '-----'
	cd tfin_$t
	let "b=0" #nb de snapshots local
	for fichier_unique in $(ls suite_ns_S000_I* | sort -n); do #remplacer toto par suite_maxwell_S000_*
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
			echo "$fichier_generique" | sed "s/I00$b/I00$a/"; #on renomme avec le  numéro du snapshot global
			mv "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/I00$b/I00$a/")
		fi
		if (($a>=10)); then
		if (($a<100)); then
			if (($b<10));then
			echo "$fichier_generique" | sed "s/I00$b/I0$a/" ; #| sed 's/I00/I0/'; #on renomme avec le  numéro du snapshot global
			mv "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/I00$b/I0$a/")
#		cp "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/$b/$a/" | sed 's/I00/I0/')
                   else
                        echo "$fichier_generique" | sed "s/I0$b/I0$a/" ; #| sed 's/I00/I0/'; #on renomme avec le  numéro du snapshot global
                        mv "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/I0$b/I0$a/")
                   fi
	   	fi
		if (($a>=100)); then
		   if (($b<10));then
                        echo "$fichier_generique" | sed "s/I00$b/I$a/" ; #| sed 's/I00/I/'; #on renomme avec le  numéro du snapshot global
                        mv "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/I00$b/I$a/")
#               cp "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/$b/$a/" | sed 's/I00/I0/')
                   else
		   if (($b<100)); then
                        echo "$fichier_generique" | sed "s/I0$b/I$a/" ; #| sed 's/I00/I0/'; #on renomme avec le  numéro du snapshot global
                        mv "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/I0$b/I$a/")
		   else
			   echo "$fichier_generique" | sed "s/I$b/I$a/" ; #| sed 's/I00/I0/'; #on renomme avec le  numéro du snapshot global
                        mv "$fichier_generique" $(echo "../rep_all/$fichier_generique" | sed "s/I$b/I$a/")
		   fi	
		fi
		fi
		fi
		done
	done
	cd $DIR_HERE
done
