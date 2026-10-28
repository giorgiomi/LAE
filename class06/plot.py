import numpy as np
import matplotlib.pyplot as plt
from scipy.optimize import curve_fit

k = np.array([15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0])
f = [8.80, 12.43, 17.58, 24.85, 35.1, 49.7, 70.2, 99.5, 140, 199, 278, 400, 556, 832, 1245, 1666]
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
plt.errorbar(k, f, yerr=df, fmt='o')
plt.plot(k_th, f_exp, '-')
plt.xlabel("k")
plt.ylabel("f [Hz]")
plt.grid()

err = np.abs(f - f_exp_k)

def cubic(x, a):
    return a*x**3

popt, pcov = curve_fit(cubic, f, err)

f_fit = np.linspace(0, np.max(f), 1000)

plt.figure()
plt.plot(f, err, 'o-')
plt.plot(f_fit, cubic(f_fit, *popt), '-')
plt.xlabel("f")
plt.ylabel(r"$|f-f_{exp}|$")
plt.yscale("log")
plt.grid()
plt.show()