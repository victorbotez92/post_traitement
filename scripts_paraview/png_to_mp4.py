import cv2
import glob

#Directories
dir_png = '/bigdata/dresdyn/botez18/PREC_ROT_AX/Re_6500/optimized_mesh/kinematic_mhd/freeze_velocity/side_wall/Rm_1000_sigma_4p5/tfin_2_ter/pngs/90_75_50/'
name_png = 'H_*.png'

output_video = dir_png+'side_Cu_Rm1000.mp4'
fps = 10

#Load images
image_files = sorted(glob.glob(dir_png+name_png))
frame = cv2.imread(image_files[0])
h, w, _ = frame.shape

#Define video writer
fourcc = cv2.VideoWriter_fourcc(*"mp4v")
out = cv2.VideoWriter(output_video, fourcc, fps, (w, h))

#Write frames to video
for img in image_files:
    frame = cv2.imread(img)
    out.write(frame)

out.release()
print(f'Video saved as {output_video}')