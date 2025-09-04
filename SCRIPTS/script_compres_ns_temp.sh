#!/bin/bash

##filename="a.exe"
filename="data"

dirhere=$(pwd)


echo "RUN DIRECTORY : "$dirhere

list_dir=$(find . -name "$filename" -exec dirname {} \; )
#list_dir=$(ls -d ttfin_*)
##list_dir=$(ls -d tfin*_mod8)
echo $list_dir

for dir_name in $list_dir
do 
   cd $dir_name
   echo $(pwd)

#  rm -f a.* dd.plt norme* suite*S000.*  suite*S001.* 
   rm -f *exe suite*S000.* a.tar.gz
   
   tar -cvf suite_ns.tar suite_ns_*I*
   rm -f suite_ns_*I*
#  gzip suite_ns.tar
   

   tar -cvf suite_temp.tar suite_temp_*I*
   rm -f suite_temp_*I*
#  gzip suite_temp.tar
   
   tar -cvf fort_file.tar fort.*
   gzip fort_file.tar
#  rm -f fort.*

   tar -cvf energy_u_temp.tar e_c* temp_* *max*
   gzip energy_u_temp.tar
#  rm -f e_c*
   
   tar -cvf anemo.tar anemometre*
   rm -f anemometre*
   gzip anemo.tar
   
   tar -cvf pvd_vtu.tar *.pvd *.vtu
   rm -f *.pvd *.vtu
#  gzip pvd_vtu.tar
   
   cd $dirhere

done

exit

