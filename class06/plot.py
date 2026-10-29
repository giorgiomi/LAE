import numpy as np
import matplotlib.pyplot as plt
from scipy.optimize import curve_fit

k = np.array([15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0])
f = np.array([8.80, 12.43, 17.58, 24.85, 35.1, 49.7, 70.2, 99.5, 140, 199, 278, 400, 556, 832, 1245, 1666])
df = np.array([0.02, 0.02, 0.02, 0.05, 0.1, 0.1, 0.2, 0.5, 1, 1, 1, 1, 1, 2, 5, 2])

k_th = np.linspace(k.min(), k.max(), 100)
T = 100e-6
eps = 1/2**(k_th+1)
alpha = eps / (2-eps)
f_exp = np.sqrt(alpha) / (np.pi * T)

T = 100e-6
eps = 1/2**(k+1)
alpha = eps / (2-eps)
f_exp_k = np.sqrt(alpha) / (np.pi * T)

plt.figure()
plt.errorbar(k, f, yerr=df, fmt='o', label='data')
plt.plot(k_th, f_exp, '-', label='expected')
plt.xlabel("k")
plt.ylabel("f [Hz]")
plt.title("Oscillator frequency characterization")
plt.legend()
plt.yscale("log")
plt.grid()

plt.savefig("freq_charact.png", dpi=300)

err = np.abs(f - f_exp_k)

def cubic(x, a):
    return a*x**3

omega0_T = 2*np.pi*f*T
popt, pcov = curve_fit(cubic, omega0_T, err)

x_fit = np.linspace(0.004, np.max(omega0_T), 1000)

plt.figure()
plt.plot(omega0_T, err, 'o-', label='data')
plt.plot(x_fit, cubic(x_fit, *popt), '-', label='cubic fit')
plt.xlabel(r"$\omega_0 T$")
plt.ylabel(r"$|f-f_{exp}| [Hz]$")
# plt.yscale("log")
plt.grid()
plt.title("Simulation error behavior")
plt.xscale("log")
plt.yscale("log")
plt.legend()

plt.savefig("simul_error.png", dpi=300)

plt.show()

