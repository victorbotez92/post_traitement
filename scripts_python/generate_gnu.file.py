# generate_gnuplot_script.py

MF = 100
import os

script_dir = os.path.dirname(os.path.abspath(__file__))+'/'

def generate_plot_block(start, end, step):
    """Generate one block of plot commands with pause -1"""
    lines = []
    plots = []
    for m in range(start, end + 1, step):
        plots.append(f"'e_c_u_{m}' u 1:2 ti 'Ec(m={m})' w l")
    lines.append("p " + ",".join(plots))
    lines.append("pause -1")
    return "\n".join(lines)


def main():
    with open(script_dir+f"../gnu.fileec{MF}", "w") as f:
        # First special block (single plot for m=0)
        f.write("p 'e_c_u_0' u 1:2 ti 'Ec(m=0)' w l\n")
        f.write("pause -1\n")
        f.write("#set term post enh 20\n")
        f.write("#set out 'ec_impair.eps'\n")
        f.write("set xlab 'temps'\n")

        # Odd m values (1 to MF)
        f.write(generate_plot_block(1, MF, 2) + "\n")

        # Even m values (0 to MF)
        f.write(generate_plot_block(0, MF, 2) + "\n")

        # Mixed block: even 0–10 and odd 1–11
        plots = []
        for m in range(0, 11, 2):  # 0,2,4,6,8,10
            plots.append(f"'e_c_u_{m}' u 1:2 ti 'Ec(m={m})' w l")
        for m in range(1, 12, 2):  # 1,3,5,7,9,11
            plots.append(f"'e_c_u_{m}' u 1:2 ti 'Ec(m={m})' w l")
        f.write("p " + ",".join(plots) + "\n")

    print(f"✅ File 'gnu.fileec{MF} has been generated.")


if __name__ == "__main__":
    test = True
    if os.path.exists(script_dir+f"../gnu.fileec{MF}"):
        test = input(f"gnu.fileec{MF} already exists, do you want to replace it? (t/f)")
        if test == 't':
            test = True
        elif test == 'f':
            test = False
        else:
            raise ValueError(f'please type either t or f, not {test}')
    if test:
        main()
    else:
        print(f'❌ generation of gnu.fileec{MF} cancelled')
