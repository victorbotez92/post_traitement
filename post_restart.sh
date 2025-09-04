#!/bin/bash
## concatene ds le directory BILAN les e_c_u_mode et e_cm_h_mode
## pr faire afficher les commandes
##set -x

Nmax=79

dirlist=$(ls -d tfin*)
#sortedlist='tfin_150  tfin_350  tfin_50   tfin_650  tfin_850 tfin_1050 tfin_250  tfin_450  tfin_550  tfin_750  tfin_950 tfin_1150 tfin_1250 tfin_1350 tfin_1450 tfin_1550 tfin_1650 tfin_1750 tfin_1850'
sortedlist=$(for d in $dirlist ; do echo ${d#} ; done |sort -n)


mkdir BILAN

# traitement de fichiers de type 'e_c_u e_cm_h en_u en_h en_anti_u en_anti_h en_sym_u en_sym_h'
	
echo "Sorted list of directories:"
echo "$sortedlist"

sleep 5

	for t in $sortedlist ; do 
            for ((N=0;N<=Nmax;N+=1))
            do
 		cat $t/e_c_u_$[N] >> BILAN/e_c_u_$[N]
 		cat $t/norme_comp_u_$[N] >> BILAN/norme_comp_u_$[N]
#!		cat $t/e_cm_h_$[N] >> BILAN/e_cm_h_$[N]
#! 		cat $t/norme_comp_h_$[N] >> BILAN/norme_comp_h_$[N]

            done
        	cat $t/fort.11  >> BILAN/fort.11
        	cat $t/fort.78  >> BILAN/fort.78
        	cat $t/fort.86  >> BILAN/fort.86
        	cat $t/fort.88  >> BILAN/fort.88
        	cat $t/fort.97  >> BILAN/fort.97
        	cat $t/fort.98  >> BILAN/fort.98
        	cat $t/fort.99  >> BILAN/fort.99
        	cat $t/fort.665 >> BILAN/fort.665
        	cat $t/fort.666 >> BILAN/fort.666
        	cat $t/fort.667 >> BILAN/fort.667
        	cat $t/fort.888  >> BILAN/fort.888
                cat $t/fort.31   >> BILAN/fort.31
                cat $t/fort.41   >> BILAN/fort.41
                cat $t/fort.51   >> BILAN/fort.51
                cat $t/fort.52   >> BILAN/fort.52
			# # cat $t/fort.75   >> BILAN/fort.75
	done

DIR_HERE=$(pwd)
# BE CAREFULL, you need to copy all your suite_ns* in tfin_* on scratch BEFORE because they are erased via mv command!
echo $DIR_HERE
sortedlist=$(for d in $dirlist ; do echo ${d#tfin_} ; done |sort -n)
mkdir rep_all # create rep_all directory where all suite* will be copied
let "a=0"; #nb de snapshots total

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
