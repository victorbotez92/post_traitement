import numpy as np
import matplotlib.pyplot as plt


dir = '/lustre/fsn1/projects/rech/nor/uwl72el/PREC_ROT_AX_V5p4/Re_6500_Po_0p1/nst/mesh_LES_4_4S/restart_t_1050/tfin_7'
MF = 100

nb_energies_together = 1
# times = 10*np.arange(50)
arg_times = np.array([-150,-100,-50,-25,-10,-1])
energies = [[] for _ in arg_times]

en_type = 'e_c_u'#'e_cm_h'#
once_nb_snapshots = False

for mF in range(0,MF,nb_energies_together):
    name_file = dir+'/'+en_type
    for i in range(nb_energies_together):
        name_file += f'_{mF+i}'
    with open(name_file,"r") as f:
        new_en = np.loadtxt(f)
        if not once_nb_snapshots:
            nb_snapshots = len(new_en)
            times = new_en[arg_times,0]
            print(nb_snapshots)
            once_nb_snapshots = True
        for i in range(nb_energies_together):
            for t,time in enumerate(arg_times):
                energies[t].append(new_en[time,1+i])

X = 1+np.arange(len(energies[0]))

plt.xlabel('Fourier mode')
plt.ylabel('energy')
for t,elm in enumerate(energies):
    plt.plot(X,elm,label=f'time {times[t]}: mF_max = {np.argmax(elm)}')
# plt.plot(X,X**(-5/3))
plt.loglog()
plt.legend()
plt.grid(True)
# plt.show()
plt.savefig(dir+'/'+f"{en_type}.png")
