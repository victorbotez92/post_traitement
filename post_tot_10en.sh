#!/bin/bash
# sommer les energies totale, sym, anti_sym (voir definition de sym/anti ds main_mhd.f90)

basedir=/gpfs/workdir/botezv/MY_APPLICATIONS_SFEMaNS_GIT/PREC_ROT_AX/Re_500_nst
#basedir=/workgpfs/rech/nor/rnor522/MY_APPLICATIONS_SFEMaNS_v3.0/PRECESSION_LC/RE_15000_LES
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION/PREC_HYDRO/Re4000_PREC0p15_ANG90_LES/TESTS_LES_Re4000/DNS_CN
#basedir=/workgpfs/rech/nor/rnor522/MY_APPLICATIONS_SFEMaNS_v3.0/PRECESSION_LC/RE_4000_LES
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION_EQ/PREC_HYDRO/Re4000_PREC0p15_ANG90_rot_eq_v2.1
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION/PREC_HYDRO/Re4000_PREC0p15_ANG90_LES
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION/PREC_HYDRO/Re4000_PREC0p15_ANG90_LES/TESTS_LES_Re4000/SFEMaNS_v2.2_tbegin_200/LES_modale_fixed
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION/PREC_HYDRO/Re7500_PREC0p15_ANG90_LES
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION/PREC_HYDRO/Re15000_PREC0p15_ANG90_LES
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION/PREC_HYDRO/Re10000_PREC0p15_ANG90_LES
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION/PREC_MHD/Re7500_PREC0p15_ANG90_Rm3000
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION/PREC_HYDRO/TESTS_LES_Re4000/LES_MODALE_RES_NS
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION/PREC_HYDRO/Re2500_PREC0p05_ANG90_PETSC_v1
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION/PREC_HYDRO/CN_test
#basedir=/workgpfs/rech/nor/rnor522/PRECESSION_EQ/PREC_HYDRO/Re2000_PREC0p15_ANG90_rot_eq_v2
#basedir=/workdir/coro/nore/PRECESSION/PREC_HYDRO/Re2000_PREC0p033_ANG90_PETSC
#basedir=/datagauloise/coro/nore/save_workdir_turing/NORE/PRECESSION/PREC_MHD/Re1200_PREC0p15_ANG90_SIDE_LINEAR_GROWTH_PETSC/Re1200_PREC0p15_ANG90_SIDE_Rm400_sigma4p5_v1

#dirlist=$(ls -d tfin*LES)
dirlist=$(ls -d tfin*)
#dirlist=$(ls -d tfin*_LES_MODALE)
#dirlist=$(ls -d tfin*old_LES)
#dirlist=$(ls -d tfin*LES_old)

# traitement de fichiers de type 'ecu ecusym ecuanti ecNorth ecSouth ecu_d ecus_d ecua_d ecuN_d ecuS_d'
#for code in cm_h ; do
for code in c_u ; do
#for code in c_u cm_h ; do
	shortcode=${code#*_}
	for d in $dirlist ; do 
		echo "traitement du repertoire $d..." 
		cd $basedir/$d
		# traitement de l'energie totale
		perl -ane '
			/^\s*#/&&next;  # sauter les lignes de header
			for(@F[1..$#F/10]){$s[$.]+=$_};  # sommer le dixieme du paquet apres la colonne 0
			$t[$.]=$F[0];  # mettre le temps ds le tableau t avec $. = numero de la ligne
			$.=0 if eof; # reinitialisation du numero de la ligne a eof
			END{
				print map{
					"$t[$_]\t$s[$_]\n" # \t = tab, \n = retour chariot
					}
					grep {$t[$_] ne ""}0..$#s # filtre le header
				} 
			' e_${code}* > en_${shortcode} # e_c_u* >en_u
		tf=${d#tfin_} # le temps du run
			echo "traitement standard du $d"
			# traitement de l'energie sym
			perl -ane '
				/^\s*#/&&next;  # sauter les lignes de header
				for(@F[$#F/10+1..$#F*2/10]){$s[$.]+=$_};  # sommer le 2e dixieme du paquet apres la colonne 0
				$t[$.]=$F[0];  # mettre le temps ds le tableau t avec $. = numero de la ligne
				$.=0 if eof; # reinitialisation du numero de la ligne a eof
				END{
					print map{
						"$t[$_]\t$s[$_]\n" # \t = tab, \n = retour chariot
						}
						grep {$t[$_] ne ""}0..$#s # filtre le header
					} 
				' e_$code* >en_sym_$shortcode
			# traitement de l'energie anti
			perl -ane '
				/^\s*#/&&next;  # sauter les lignes de header
				for(@F[$#F*2/10+1..$#F*3/10]){$s[$.]+=$_};  # sommer le 3e dixieme du paquet apres la colonne 0
				$t[$.]=$F[0];  # mettre le temps ds le tableau t avec $. = numero de la ligne
				$.=0 if eof; # reinitialisation du numero de la ligne a eof
				END{
					print map{
						"$t[$_]\t$s[$_]\n" # \t = tab, \n = retour chariot
						}
						grep {$t[$_] ne ""}0..$#s # filtre le header
					} 
				' e_${code}* >en_anti_$shortcode

			# traitement de l'energie north
			perl -ane '
				/^\s*#/&&next;  # sauter les lignes de header
				for(@F[$#F*3/10+1..$#F*4/10]){$s[$.]+=$_};  # sommer le 4e dixieme du paquet apres la colonne 0
				$t[$.]=$F[0];  # mettre le temps ds le tableau t avec $. = numero de la ligne
				$.=0 if eof; # reinitialisation du numero de la ligne a eof
				END{
					print map{
						"$t[$_]\t$s[$_]\n" # \t = tab, \n = retour chariot
						}
						grep {$t[$_] ne ""}0..$#s # filtre le header
					} 
				' e_${code}* >en_north_$shortcode
			# traitement de l'energie south
			perl -ane '
				/^\s*#/&&next;  # sauter les lignes de header
				for(@F[$#F*4/10+1..$#F*5/10]){$s[$.]+=$_};  # sommer le 5e dixieme du paquet apres la colonne 0
				$t[$.]=$F[0];  # mettre le temps ds le tableau t avec $. = numero de la ligne
				$.=0 if eof; # reinitialisation du numero de la ligne a eof
				END{
					print map{
						"$t[$_]\t$s[$_]\n" # \t = tab, \n = retour chariot
						}
						grep {$t[$_] ne ""}0..$#s # filtre le header
					} 
				' e_${code}* >en_south_$shortcode
			# traitement de l'energie difference avec vv_exact
			perl -ane '
				/^\s*#/&&next;  # sauter les lignes de header
				for(@F[$#F*5/10+1..$#F*6/10]){$s[$.]+=$_};  # sommer le 6e dixieme du paquet apres la colonne 0
				$t[$.]=$F[0];  # mettre le temps ds le tableau t avec $. = numero de la ligne
				$.=0 if eof; # reinitialisation du numero de la ligne a eof
				END{
					print map{
						"$t[$_]\t$s[$_]\n" # \t = tab, \n = retour chariot
						}
						grep {$t[$_] ne ""}0..$#s # filtre le header
					} 
				' e_${code}* >en_dif_$shortcode
			# traitement de l'energie sym difference avec vv_exact
			perl -ane '
				/^\s*#/&&next;  # sauter les lignes de header
				for(@F[$#F*6/10+1..$#F*7/10]){$s[$.]+=$_};  # sommer le 7e dixieme du paquet apres la colonne 0
				$t[$.]=$F[0];  # mettre le temps ds le tableau t avec $. = numero de la ligne
				$.=0 if eof; # reinitialisation du numero de la ligne a eof
				END{
					print map{
						"$t[$_]\t$s[$_]\n" # \t = tab, \n = retour chariot
						}
						grep {$t[$_] ne ""}0..$#s # filtre le header
					} 
				' e_${code}* >en_dif_sym_$shortcode
			# traitement de l'energie anti difference avec vv_exact
			perl -ane '
				/^\s*#/&&next;  # sauter les lignes de header
				for(@F[$#F*7/10+1..$#F*8/10]){$s[$.]+=$_};  # sommer le 8e dixieme du paquet apres la colonne 0
				$t[$.]=$F[0];  # mettre le temps ds le tableau t avec $. = numero de la ligne
				$.=0 if eof; # reinitialisation du numero de la ligne a eof
				END{
					print map{
						"$t[$_]\t$s[$_]\n" # \t = tab, \n = retour chariot
						}
						grep {$t[$_] ne ""}0..$#s # filtre le header
					} 
				' e_${code}* >en_dif_anti_$shortcode
			# traitement de l'energie North difference avec vv_exact
			perl -ane '
				/^\s*#/&&next;  # sauter les lignes de header
				for(@F[$#F*8/10+1..$#F*9/10]){$s[$.]+=$_};  # sommer le 9e dixieme du paquet apres la colonne 0
				$t[$.]=$F[0];  # mettre le temps ds le tableau t avec $. = numero de la ligne
				$.=0 if eof; # reinitialisation du numero de la ligne a eof
				END{
					print map{
						"$t[$_]\t$s[$_]\n" # \t = tab, \n = retour chariot
						}
						grep {$t[$_] ne ""}0..$#s # filtre le header
					} 
				' e_${code}* >en_dif_north_$shortcode
			# traitement de l'energie South difference avec vv_exact
			perl -ane '
				/^\s*#/&&next;  # sauter les lignes de header
				for(@F[$#F*9/10+1..$#F*10/10]){$s[$.]+=$_};  # sommer le 10e dixieme du paquet apres la colonne 0
				$t[$.]=$F[0];  # mettre le temps ds le tableau t avec $. = numero de la ligne
				$.=0 if eof; # reinitialisation du numero de la ligne a eof
				END{
					print map{
						"$t[$_]\t$s[$_]\n" # \t = tab, \n = retour chariot
						}
						grep {$t[$_] ne ""}0..$#s # filtre le header
					} 
				' e_${code}* >en_dif_south_$shortcode
	done
	
	sortedlist=$(for d in $dirlist ; do echo ${d#tfin_} ; done |sort -n)
	cd $basedir
 	rm -f en_${shortcode}_tot en_anti_${shortcode}_tot en_sym_${shortcode}_tot
 	rm -f en_south_${shortcode}_tot en_north_${shortcode}_tot
 	rm -f en_dif_${shortcode}_tot en_dif_anti_${shortcode}_tot en_dif_sym_${shortcode}_tot
 	rm -f en_dif_south_${shortcode}_tot en_dif_north_${shortcode}_tot
	for t in $sortedlist ; do 
		cat tfin_$t/en_${shortcode} >> en_${shortcode}_tot
		cat tfin_$t/en_anti_${shortcode} >> en_anti_${shortcode}_tot
		cat tfin_$t/en_sym_${shortcode} >> en_sym_${shortcode}_tot
                cat tfin_$t/en_north_${shortcode} >> en_north_${shortcode}_tot
                cat tfin_$t/en_south_${shortcode} >> en_south_${shortcode}_tot
		cat tfin_$t/en_dif_${shortcode} >> en_dif_${shortcode}_tot
		cat tfin_$t/en_dif_sym_${shortcode} >> en_dif_sym_${shortcode}_tot
		cat tfin_$t/en_dif_anti_${shortcode} >> en_dif_anti_${shortcode}_tot
		cat tfin_$t/en_dif_north_${shortcode} >> en_dif_north_${shortcode}_tot
		cat tfin_$t/en_dif_south_${shortcode} >> en_dif_south_${shortcode}_tot
	done
done
