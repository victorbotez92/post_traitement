#!/bin/sh

########################
## using "convert" from ImageMagick to do ps convert into PNG
#########################

echo PS convert to PNG, please wait the process
#for INP in *.ps
for INP in *.eps
do
#newname=`basename $INP .ps`
newname=`basename $INP .eps`
convert -density 300 -geometry 100% $INP $newname.png
### good resolution for PAPERS:convert -density 600 -geometry 100% $INP $newname.png
echo "convert $INP to $newname.png completely"
done
echo "process ended, please check your graphical files"
