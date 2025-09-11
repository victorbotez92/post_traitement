from paraview.simple import *
import os
import shutil
import numpy as np

####################################

def string_H_from_stbp(it,s=None,is_vtu=True):
    if is_vtu:
        return 'H_1_'+str(it)+'_proc_'+str(s)+'.vtu'
    else:
        return 'H_1_'+str(it)+'.pvd'

def string_MagField_from_postpro(it,s=None,is_vtu=True):
    if is_vtu:
        return 'MagField'+'_proc_'+str(s)+'_it_'+str(it)+'.vtu'
    else:
        return 'MagField.pvd'

def string_Velocity_from_postpro(it,s=None,is_vtu=True):
    if is_vtu:
        return 'Velocity'+'_proc_'+str(s)+'_it_'+str(it)+'.vtu'
    else:
        return 'Velocity.pvd'

raw_string = string_H_from_stbp
####################################

it_ini = 1
it_fin = 9

path_in = '/home/botez18/paraviews/script_pvbatch/template/'

S = 2
template_pvsm = f'state.pvsm'
dir_in_template = '/home/botez18/paraviews/test_pvbatch/'
pvd_in_template = 'H_1_1.pvd'

vtu_string = 'H_1_'

path_out = f'/home/botez18/paraviews/script_pvbatch/output_png/'
str_out = 'H_'


for it in range(it_ini,it_fin+1):

    #====== State.pvsm manipulation
    with open(path_in+template_pvsm,'r') as f:
        lines = f.read()

    lines = lines.replace(pvd_in_template, vtu_string+str(it)+'.pvd')
    lines = lines.replace(dir_in_template, path_out)

    with open(path_out+'modified_state.pvsm','w') as f:
        f.write(lines)
         
    for s in range(S):
        shutil.copy(path_in+raw_string(it,s=s+1), path_out+raw_string(it,s=s+1))
    shutil.copy(path_in+raw_string(it,is_vtu=False), path_out+raw_string(it,is_vtu=False))
    
    
    #======= Creating .png file

    #### disable automatic camera reset on 'Show'
    paraview.simple._DisableFirstRenderCameraReset()

    output_file = f'{path_out}{str_out}{it:02d}.png'
    # load state
    LoadState(path_out+'modified_state.pvsm')
    # find view
    renderView1 = FindViewOrCreate('RenderView1', viewtype='RenderView')
    # set active view
    SetActiveView(renderView1)

    # save screenshot
    SaveScreenshot(output_file, renderView1, ImageResolution=[1360, 960])#,    TransparentBackground=1)

    for s in range(S):
        os.remove(path_out+raw_string(it,s=s+1))
    os.remove(path_out+raw_string(it,is_vtu=False))

    print('Finished iteration it = ', it)
