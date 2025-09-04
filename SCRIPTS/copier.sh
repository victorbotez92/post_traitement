#!/bin/bash
completer_zeros () {  #fonction qui ajuste le nombre de caractères
if [ $1 -lt 10 ] ; then
  echo "00$1"
elif [ $1 -lt 100 ] ; then
  echo "0$1"
elif [ $1 -lt 1000 ] ; then
  echo "$1"
else
  echo "completer_zero : trop grand argument" >&2; exit
fi
}
if [ ! $# -eq 2 ]; then
  echo "Wrong number of arguments" >&2; exit
fi

dir_in=/gpfswork/rech/nor/rnor587/MY_APPLICATIONS_SFEMaNS_v5.3/VKS_TM87_PDF_DR/RE_6d3_ANTI_CONTRA_TM87_DNS_nolidlayer_fine/tfin_
for i in `seq $1 $2`; do
  iter=`completer_zeros $i`
  for j in `seq 0 7`; do
    mv $(echo "$dir_in/suite_ns_S00$j"'_I'"$iter.VK_TM87_nolidlayer_0p01_0p003.FEM") .
  done
done
echo 'FINI'
