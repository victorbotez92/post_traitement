import numpy as np
import os

dirlist = ['']#,'tfin_1_sym_B','tfin_2_sym_B'

current_path = os.getcwd()

list_en = ['tot','sym','anti','north','south']

print("Working in Path:", current_path)

en_templates = []
en_str = []
if os.path.exists(os.path.join(current_path,dirlist[0],'e_c_u_0')):
    en_templates.append('e_c_u_')
    en_str.append('u_')
if os.path.exists(os.path.join(current_path,dirlist[0],'e_cm_h_0')):
    en_templates.append('e_cm_h_')
    en_str.append('h_')

if len(en_templates) == 0:
    raise FileNotFoundError("No energies to gather were found!")
else:
    print(f'Will gather the data from {en_templates}')

for i,type_en in enumerate(en_templates):
    print(f'Doing {type_en}')
    new_en = []
    for j,direction in enumerate(dirlist):
        print(f'    Entering {direction}')
        mF = 0
        while os.path.exists(os.path.join(current_path,direction,f'{type_en}{mF}')):
            with open(os.path.join(current_path,direction,f'{type_en}{mF}'),'r') as f:
                new_en = np.loadtxt(f)
            if mF == 0:
                en = new_en.copy()
            else:
                en[:,1:] += new_en[:len(en),1:]
            mF += 1
        if j == 0:
            cumulated_en = en.copy()
        else:
            cumulated_en = np.vstack((cumulated_en,en))
        print(f'    Finished {direction}')
    for j,type_en in enumerate(list_en):
        print(f'        Writing {type_en}')
        dir_save = os.path.join(current_path,f'{en_str[i]}{type_en}')
        np.savetxt(dir_save,cumulated_en[:,[0,j+1]])
    
        