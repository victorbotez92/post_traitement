python /home/botez18/POST_TRAITEMENT/py_post_tot_6en.py
gnuplot -p -e "set logscale y; set grid; p 'h_sym' w l, 'h_anti' w l"
python /home/botez18/POST_TRAITEMENT/compute_growth_params.py
cat fitting_parameters/growth_par.txt