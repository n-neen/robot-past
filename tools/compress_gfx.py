import os

os.chdir(os.path.realpath(__file__))
os.chdir('..')
in_dir = os.getcwd() + '\\data\\gfx'
out_dir = os.getcwd() + in_dir + '\\compressed'
slash = '\\'

for file in [f for f in os.listdir(in_dir) if os.path.isfile(os.path.join(in_dir, f))]:
    os.system(f"lz4 -12 {file} {out_dir + slash + file + '.lz4'}")