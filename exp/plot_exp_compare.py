import numpy as np
import matplotlib.pyplot as plt

def load_data(filename):
    data = np.loadtxt(filename)
    return data[:, 0], data[:, 1]

x_custom, exp_custom = load_data('custom_exp_output.txt')
x_builtin, exp_builtin = load_data('builtin_exp_output.txt')
exp_numpy = np.exp(x_custom)

plt.figure(figsize=(12, 7))
plt.plot(x_custom, exp_custom, label='Ada Custom Exp', color='red')
plt.plot(x_builtin, exp_builtin, label='Ada Built-in Exp', color='green')
plt.plot(x_custom, exp_numpy, label='Python numpy.exp', color='blue', linestyle='--')
plt.xlabel('x')
plt.ylabel('exp(x)')
plt.title('Comparison of Exponential Functions')
plt.legend()
plt.grid(True)
plt.show()
