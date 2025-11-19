import numpy as np
import matplotlib.pyplot as plt
from scipy.optimize import curve_fit
import  os

def f(x,a,b,w,phi,A):
    return (np.cos(w*x-phi)+A)*np.exp(x*a+b)

def f_expo(x,a,b):
    return np.exp(x*a+b)

def rm_expo_growth(en, times, ind_ti, ind_tf):
    en_out = en.copy()
    a_first_guess = np.log(en[ind_tf]/en[ind_ti])/(times[ind_tf]-times[ind_ti])
    b_first_guess = (np.log(en[ind_ti:ind_tf])-a_first_guess*times[ind_ti:ind_tf]).mean()
    return en_out/np.exp(a_first_guess*times+b_first_guess)

def find_local_extrema(en,ind_ti,ind_tf):
    ind_local_extrema = []
    x0 = en[ind_ti]
    x1 = en[ind_ti+1]
    x2 = en[ind_ti+2]
    ini_sign_slope = x1-x0
    sign_slope = ini_sign_slope
    cur_ind = ind_ti
    
    while cur_ind+1 < ind_tf:
        if (x2-x1)*sign_slope < 0:
            sign_slope = x2-x1
            if (x2-x1)*ini_sign_slope > 0:
                ind_local_extrema.append(cur_ind+1)
        cur_ind += 1
        x0 = en[cur_ind]
        x1 = en[cur_ind+1]
        x2 = en[cur_ind+2]
    return ind_local_extrema

def initial_guess_expo(times, en, ind_ti, ind_tf):
    a = np.log(en[ind_tf]/en[ind_ti])/(times[ind_tf]-times[ind_ti])
    b = np.log(en[ind_tf])-a*times[ind_tf]
    return a,b

def initial_guess(ind_local_extrema, times, en):
    
    ind_local_extrema = np.array(ind_local_extrema)
    t_diff = np.diff(times[ind_local_extrema])
    T = np.mean(t_diff)
    w = 2*np.pi/T        
    phi = w*times[ind_local_extrema[0]]

    if en[ind_local_extrema[0]] < en[ind_local_extrema[1]]:
        phi += np.pi
    
    val_f,val_i = en[ind_local_extrema[-1]],en[ind_local_extrema[0]]
    t_val_f,t_val_i = times[ind_local_extrema[-1]],times[ind_local_extrema[0]]
    a = np.log(val_f/val_i)/(t_val_f-t_val_i)

    cut_en = en[ind_local_extrema[0]:ind_local_extrema[-1]]
    cut_times = times[ind_local_extrema[0]:ind_local_extrema[-1]]

    K = cut_en[1:]/cut_en[:-1]/np.exp(a*(times[1]-times[0]))
    c_plus = np.cos(w*cut_times[1:]-phi)
    c_minus = np.cos(w*cut_times[:-1]-phi)
    A = np.mean((c_plus-K*c_minus)/(K-1))
    A = np.abs(A)
    # A_times_exp_b = np.mean(cut_en/np.exp(a*cut_times))
    A_times_exp_b = np.abs(np.mean(cut_en/np.exp(a*cut_times)))

    b = np.log(A_times_exp_b/A)

    return a,b,w,phi,A


def find_fit_expo(f, times, en, ind_ti, ind_tf, path_save):
    a,b = initial_guess_expo(times, en, ind_ti, ind_tf)
    p0 = (a,b)
    w = 0
    phi = 0
    A = 0
    try:
        p_opt,m_cor = curve_fit(f_expo,times[ind_ti:ind_tf],en[ind_ti:ind_tf],p0=p0)
    except RuntimeError:
        plt.plot(times[ind_ti:ind_tf],en[ind_ti:ind_tf],label='Energy to fit')
        plt.plot(times[ind_ti:ind_tf],f(times,a,b,w,phi,A)[ind_ti:ind_tf],'-',
                 label=rf'first guess: $e^{{at+b}}$; $a = {a:.4f}$; $b = {b:.2f}$')
        plt.semilogy()
        plt.grid(True)
        plt.xlabel('Times')
        plt.legend()
        plt.savefig(path_save+'/error_fit_expo.png')
        plt.close()
        raise RuntimeError("Optimal parameters not found for exponential")
    a_opt,b_opt = p_opt
    err = np.concatenate((np.sqrt(np.diag(m_cor)),np.array([0,0,0])))
    return a_opt,b_opt,0,0,0,err

def find_fit(f, ind_local_extrema, times, en, ind_ti, ind_tf, path_save):
    a,b,w,phi,A = initial_guess(ind_local_extrema, times, en)
    p0 = (a,b,w,phi,A)
    # print(np.shape(times[ind_ti:ind_tf]),np.shape(en[ind_ti:ind_tf]),p0)
    try:
        p_opt,m_cor = curve_fit(f,times[ind_ti:ind_tf],en[ind_ti:ind_tf],p0=p0)
    except RuntimeError:
        plt.plot(times[ind_ti:ind_tf],en[ind_ti:ind_tf],label='Energy to fit')
        plt.plot(times[ind_ti:ind_tf],f(times,a,b,w,phi,A)[ind_ti:ind_tf],'-',
                 label=rf'first guess: $(A+cos(\omega*t-\phi))e^{{at+b}}$; $\omega = {w:.2f}$; $a = {a:.4f}$; $A = {A:.2f}$; $b = {b:.2f}$')
        plt.semilogy()
        plt.grid(True)
        plt.xlabel('Times')
        plt.legend()
        plt.savefig(path_save+'/error_fit.png')
        plt.close()
        raise RuntimeError("Optimal parameters not found")
    a_opt,b_opt,w_opt,phi_opt,A_opt = p_opt
    err = np.sqrt(np.diag(m_cor))
    return a_opt,b_opt,w_opt,phi_opt,A_opt,err

def find_fit_derivative(f, times, en, ind_ti, ind_tf, path_save):
    en_derivative = np.diff(en)/(times[1]-times[0])
    ind_local_extrema = find_local_extrema(en_derivative,ind_ti,ind_tf-1)
    # adjust_sign = np.sign(np.sum(en_derivative))
    a,b,w,phi,A = initial_guess(ind_local_extrema, times[:-1], en_derivative)
    p_der = (a,b,w,phi,A)
    # print('p_der is', p_der)
    try:
        p_opt_der,_ = curve_fit(f,times[ind_ti:ind_tf-1],en_derivative[ind_ti:ind_tf-1],p0=p_der)
    except RuntimeError:
        plt.plot(times[ind_ti:ind_tf-1],en_derivative[ind_ti:ind_tf-1],label='Energy to fit')
        plt.plot(times[ind_ti:ind_tf-1],f(times,a,b,w,phi,A)[ind_ti:ind_tf-1],'-',label=rf'first guess: $(A+cos(\omega*t-\phi))e^{{at+b}}$; $\omega = {w:.2f}$; $a = {a:.4f}$; $A = {A:.2f}$; $b = {b:.2f}$')
        plt.semilogy()
        plt.grid(True)
        plt.xlabel('Times')
        plt.legend()
        plt.savefig(path_save+'/error_fit_derivative.png')
        plt.close()
        raise RuntimeError("Optimal parameters not found")
    a,b,w,phi,A = p_opt_der
    # print('p_opt_der is',p_opt_der)
    A = A*(np.sqrt(w**2 + a**2))/(a)
    phi = phi - np.arctan(w/a)

    # b = np.log(np.exp(b)/np.sqrt(w**2 + a**2))
    b = np.log(en[ind_tf]/(A+np.cos(a*times[ind_tf]-phi)))-a*times[ind_tf]

    p0 = (a,b,w,phi,A)
    # print('p0 is',p0)
    try:
        p_opt,m_cor = curve_fit(f,times[ind_ti:ind_tf],en[ind_ti:ind_tf],p0=p0)
        a_opt,b_opt,w_opt,phi_opt,A_opt = p_opt
        err = np.sqrt(np.diag(m_cor))
    except RuntimeError:
        a_opt,b_opt,w_opt,phi_opt,A_opt = p0
        err = np.array([0,0,0,0,0])
    return a_opt,b_opt,w_opt,phi_opt,A_opt,err


def fit_en_data(list_dir,path_save,col_t = 0,col_E = 5,from_SFEMaNS=True):
    titles, gammas, omegas, As = [],[],[],[]
    for title, ti, name_file in list_dir:
        if from_SFEMaNS:
            with open(name_file,"r") as data:
                e = (np.loadtxt(data)).T
            
            times = np.array(e[col_t])
            en = np.array(e[col_E])
        else:
            with open(name_file,"r", encoding='ascii') as data:
                raw_data = [line.strip().split() for line in data]
            en = np.empty(len(raw_data))
            times = np.empty(len(raw_data))
            for i,elm in enumerate(raw_data):
                times[i] = float(elm[0])
                en[i] = float(elm[1])
            #print(f'doing {title}. Type in the Rm')
            Rm = float(input(f"doing {title}. Type in the Rm \n"))
            times *= Rm
            
        
        plt.plot(times,en,label='Energy to fit')
        plt.semilogy()
        plt.grid(True)
        plt.xlabel('Times')
        plt.legend()
        plt.title(title)
        plt.savefig(path_save+f'/{title}.png')
        plt.close()

        
        tf = np.max(times)
        ind_tf = np.argmin(np.abs(times-tf))-1
        
        bool_try = True
        while bool_try:
            
            
            ind_ti = np.argmin(np.abs(times-ti))
            en_no_expo = rm_expo_growth(en, times, ind_ti, ind_tf)           
            ind_local_extrema = find_local_extrema(en_no_expo,ind_ti,ind_tf)

            try:
                a_opt,b_opt,w_opt,phi_opt,A_opt,err = find_fit_expo(f, times, en, ind_ti, ind_tf, path_save)
                if np.abs(err[0]/a_opt) > 2e-4:
                    print(f"Exponential fit not satisfactory for {title}")
                    if not (len(ind_local_extrema) > 1):
                        print('WARNING: there is no local extremum')
                        try:
                            a_opt,b_opt,w_opt,phi_opt,A_opt,err = find_fit_derivative(f, times, en, ind_ti, ind_tf, path_save)
                            print(f"Oscillatory fit for derivative satisfactory for {title}")
                        except IndexError:
                            a_opt,b_opt,w_opt,phi_opt,A_opt,err = find_fit_expo(f, times, en, ind_ti, ind_tf, path_save)
                            print(f"Exponential fit unfortunately is the best for {title} though data is oscillatory")
                    else:
                        print(f"Oscillatory fit satisfactory for {title}")
                        a_opt,b_opt,w_opt,phi_opt,A_opt,err = find_fit(f, ind_local_extrema, times, en, ind_ti, ind_tf, path_save)
                else:
                    print(f'Exponential fit satisfactory for {title}')
                bool_try = False
            except RuntimeError:
                print('Time-window was non-conclusive, try with another initial time (type -1 to stop)')
                ti = float(input())
                if ti == -1:
                    raise RuntimeError("Optimal parameters not found")
                
        if np.sum(np.abs(err)) == 0:
            print('WARNING: the result obtained is based on the fit on the derivative')
        # print('Values obtained: ',a_opt,b_opt,w_opt,phi_opt,A_opt,err)

        a_err,w_err,A_err = err[0],err[2],err[4]


        fig,ax = plt.subplots(1,2,figsize=(30,10))

        ax[0].plot(times,en,label='Energy to fit')
        # plt.plot(times[ind_local_extrema],en[ind_local_extrema],'o')
        ax[0].plot(times,f(times,a_opt,b_opt,w_opt,phi_opt,A_opt),'-',label=rf'$(A+cos(\omega*t-\phi))e^{{at+b}}$; $\omega = {w_opt:.2f}\pm{w_err:.2f}$; $a = {a_opt:.4f}\pm{a_err:.4f}$; $A = {A_opt:.2f}\pm{A_err:.2f}$')
        ax[0].semilogy()
        ax[0].set_xlabel('Times')
        ax[0].grid(True)
        ax[0].legend()

        ax[1].plot(times[ind_ti:ind_tf],en[ind_ti:ind_tf],label='Energy to fit')
        # plt.plot(times[ind_local_extrema],en[ind_local_extrema],'o')
        ax[1].plot(times[ind_ti:ind_tf],f(times,a_opt,b_opt,w_opt,phi_opt,A_opt)[ind_ti:ind_tf],'-',label=rf'$(A+cos(\omega*t-\phi))e^{{at+b}}$; $\omega = {w_opt:.2f}\pm{w_err:.2f}$; $a = {a_opt:.4f}\pm{a_err:.4f}$; $A = {A_opt:.2f}\pm{A_err:.2f}$')
        ax[1].semilogy()
        ax[1].set_xlabel('Times')
        ax[1].grid(True)
        ax[1].legend()

        fig.tight_layout()
        fig.suptitle(title)
        plt.savefig(path_save+f'/{title}_with_fit.png')
        plt.close()
        
        titles.append(title)
        gammas.append(np.round(a_opt,5))
        omegas.append(np.round(w_opt,3))
        As.append(np.round(A_opt,2))
    return titles, gammas, omegas, As


# sigma = 1

list_dir = []
current_path = os.getcwd()
path_save = current_path+'/fitting_parameters/'
os.makedirs(path_save, exist_ok=True)


type_fort = 'h_sym'
start_sym = float(input("type beginning of h_sym"))
list_dir.append(('h_sym', start_sym, current_path+'/'+type_fort))

type_fort = 'h_anti'
start_anti = float(input("type beginning of h_anti"))
list_dir.append(('h_anti', start_anti, current_path+'/'+type_fort))

titles, gammas, omegas, As = fit_en_data(list_dir, path_save, col_E=1)

with open(path_save + 'growth_par.txt', 'w') as f:
    for title, gamma, omega, A in zip(titles, gammas, omegas, As):
        f.write(title+"\n")
        f.write(f"  gamma={gamma}\n")
        f.write(f"  w={omega}\n")
        f.write(f"  A={A}\n")
        f.write('\n')

# titles, gammas, omegas, As
