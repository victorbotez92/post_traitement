#!/bin/bash
## concatene ds le directory BILAN les e_c_u_mode et e_cm_h_mode
## pr faire afficher les commandes
##set -x

Nmax=79 #119 for PREC, 63 for VKS Re = 1500, 167 for VKS Re = 10000 #199 # 119 #63 #254
#basedir=/workgpfs/rech/nor/rnor522/MY_APPLICATIONS_SFEMaNS_v3.2/VKS_TM_87/ANTI_CONTRA_ROTATION/RE_5d4_LES_one_cell
#basedir=/workgpfs/rech/nor/rnor522/MY_APPLICATIONS_SFEMaNS_v3.0/VKS_TM87_LC/SHARP/RE_500/OUT_VKS_0p04_0p04

dirlist=$(ls -d tfin_*)

#sortedlist='BILAN tfin_4'

mkdir BILAN
#\rm -r BILAN/*
# faire \ls -d tfin*
#dirlist='tfin_150  tfin_350  tfin_50   tfin_650  tfin_850 tfin_1050 tfin_250  tfin_450  tfin_550  tfin_750  tfin_950 tfin_1150 tfin_1250 tfin_1350 tfin_1450 tfin_1550 tfin_1650 tfin_1750 tfin_1850'

# traitement de fichiers de type 'e_c_u e_cm_h en_u en_h en_anti_u en_anti_h en_sym_u en_sym_h'
	
sortedlist=$(for d in $dirlist ; do echo ${d#} ; done |sort -n)

# 	cd $basedir
	for t in $sortedlist ; do 
            for ((N=0;N<=Nmax;N+=1))
            do
 		cat $t/e_c_u_$[N] >> BILAN/e_c_u_$[N]
 		cat $t/norme_comp_u_$[N] >> BILAN/norme_comp_u_$[N]
		#cat $t/e_cm_h_$[N] >> BILAN/e_cm_h_$[N]
 		#cat $t/norme_comp_h_$[N] >> BILAN/norme_comp_h_$[N]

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
