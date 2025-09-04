# copy_file='file_with_partial_suites'
# #mkdir file_with_partial_suites
# current_dir='/gpfs/workdir/botezv/MY_APPLICATIONS_SFEMaNS_GIT/LES_VKS_TM73/RUNS/Current_Tests/Re1500_Rm150_mu50_CI1em6_3S_64F_beta_1_cdiv_1/paraviews/all_suites/file_with_partial_suites'


copy_file='file_with_partial_suites'
mkdir -p "$current_dir/$copy_file"
current_dir='/gpfs/workdir/botezv/MY_APPLICATIONS_SFEMaNS_GIT/LES_VKS_TM73/RUNS/Current_Tests/Re1500_Rm150_mu50_CI1em6_3S_64F_beta_1_cdiv_1/paraviews/all_suites/good_suites'


for n in $(seq 1 206); do
        formatted_n=$(printf "%03d" "$n")
        if (( (n+1) % 8 == 0 )); then
                for m in $(seq 0 2); do
                        formatted_m=$(printf "%03d" "$m")
                        n_bis=$((n + 105))
                        formatted_n_bis=$(printf "%03d" "$n_bis")
                        filename_1="suite_ns_S${formatted_m}_I${formatted_n}.mesh_005_02_2_ext3_sym.FEM"
                        filename_1_bis="suite_ns_S${formatted_m}_I${formatted_n_bis}.mesh_005_02_2_ext3_sym.FEM"
                        filename_2="suite_maxwell_S${formatted_m}_I${formatted_n}.mesh_005_02_2_ext3_sym.FEM"
                        filename_2_bis="suite_maxwell_S${formatted_m}_I${formatted_n_bis}.mesh_005_02_2_ext3_sym.FEM"
                        cp "$current_dir/$filename_1" "$current_dir/$copy_file/$filename_1_bis"
                        cp "$current_dir/$filename_2" "$current_dir/$copy_file/$filename_2_bis"
                done
        fi
done