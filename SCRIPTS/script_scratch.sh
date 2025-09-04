#!/bin/bash

#filename="a.exe"
filename="data"

dirhere=$(pwd)


echo "RUN DIRECTORY : "$dirhere

list_dir=$(find . -name "$filename" -exec dirname {} \; )
##list_dir=$(ls -d tfin*_mod8)
echo $list_dir

for dir_name in $list_dir
do 
   cd $dir_name
   echo $(pwd)

   rm -f *exe
   
   tar -cvf suite_penal.tar suite_penal*I*
   rm -f suite_penal*I*
   gzip suite_penal.tar
   
   tar -cvf suite_Ec.tar suite_Ec_*I*
   rm -f suite_Ec_*I*
   gzip suite_Ec.tar
   
   tar -cvf suite_Du.tar suite_Du_*I*
   rm -f suite_Du_*I*
   gzip suite_Du.tar
   
   tar -cvf suite_DR.tar suite_DR*I*
   rm -f suite_DR*I*
   gzip suite_DR.tar
   
   
   cd $dirhere

done

exit

