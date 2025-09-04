#!/bin/bash

rm -f glob*plt

for bubu in $(ls *m=*_*_*.plt)
do
   pref=${bubu:0:$((${#bubu}-11))}
   suff=${bubu:$((${#bubu}-7)):7}

   if [ -f glob_$pref$suff ]; then
   res=$(wc -l $bubu )
   numel=${res:0:${#res}-${#bubu}-1}
   nl=$(($numel-5))
   echo $bubu '------>' $pref$suff
   tail -n $nl $bubu >> glob_$pref$suff
   rm $bubu

   else
   echo 'creation de '$pref$suff
   echo $bubu '------>' $pref$suff
   mv $bubu glob_$pref$suff
   fi

done
