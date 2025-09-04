for f in *.f90; do mv "$f" "$(echo "$f" | sed s/f90/F90/)" ; done
