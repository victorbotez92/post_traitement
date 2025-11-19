name_subdir="fitting_parameters"
name_tar="fits.tar"

dirs=$(find . -name "$name_subdir")
#echo $dirs
tar -cvf "$name_tar" $dirs
