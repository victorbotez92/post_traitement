#!/bin/bash
for file in *.csv
do
  echo "Dealing with $file ..."
  sed -i "s/,/ /g" "$file"
done


## ou faire 
#sed -i -e 's/"Vn/#"Vn/' prof*csv
#sed -i -e 's/,/ /g' prof*csv
