#!/bin/bash

RACINE=/gpfs/users/norec/APPLICATIONS_SFEMaNS_GIT/VKS_TM87_lid_layer/LOCAL_SOURCES_14_02_24
#RACINE=/gpfswork/rech/nor/rnor522/APPLICATIONS_SFEMaNS_v5.3_uqw82cz_copie_by_idris/B_condlim/MESH
#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.3/B_condlim/electrocapillarity
#RACINE=/gpfswork/rech/nor/rnor522/MY_APPLICATIONS_SFEMaNS_GIT/LSC/KEEP_SOURCES_monofluid
#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.1/MPR/TEST_ART_COMP
#RACINE=/gpfswork/rech/nor/commun/SFEMaNS_v5.1/FEMSUB_SFEMaNS
#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.3/Declan_Keogh
#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v4.1/VKS_TM87/RMUR400/Sept_2017
#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.3/Declan_Keogh
#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.3/Declan_Keogh/GRAPPE/WITHOUT_conducting_disk
#RACINE=/gpfswork/rech/nor/commun/SFEMaNS_v5.3/FEMSUB_SFEMaNS
#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.3/Declan_Keogh/GRAPPE/WITHOUT_conducting_disk
#RACINE=/gpfswork/rech/nor/commun/SFEMaNS_v5.3/FEMSUB_SFEMaNS
#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.3/VKS_TM87_PDF_DR/VKS_TM87_PDF_DR

#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.3/VK_EVF/REF_SB
#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.3/ELP/coupling_minus

#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.3/DR_MHD/MC_06_2021
#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.3/ELP/TEST_SB_CN
#RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.0/S48_AXI_TRANSFO_022718_FROM_v4.3/NEW_TRANSFO
##RACINE=/linkhome/rech/genlim01/rnor522/APPLICATIONS_SFEMaNS_v5.0/EVF_MASS_TRANSFER/EVF_Hz_DIM_rho_boussinesq/MOVIE_AVG

for j in *.F90
##for j in *.FEM

do
  echo $j  'vs' $RACINE/$j
  read
# tkdiff $j $RACINE/$j &
  diff $j $RACINE/$j
done
