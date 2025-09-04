#!/bin/bash
dirhere=$PWD

for dir in $(find . -name 'BILAN' | sort -n); do
echo "Je suis dans $dir"
cd $dir
cd ../
/gpfswork/rech/nor/rnor587/POST_TRAITEMENT/post_emode.sh
cd BILAN/
../../../gnu.fort666
cd $dirhere
done
