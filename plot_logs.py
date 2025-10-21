import numpy as np
import matplotlib.pyplot as plt

def load_data(filename):
    data = np.loadtxt(filename)
    return data[:,0], data[:,1]

x_custom, log_custom = load_data('custom_log_output.txt')
x_builtin, log_builtin = load_data('builtin_log_output.txt')

log_numpy = np.log(x_custom)

plt.figure(figsize=(10,6))
plt.plot(x_custom, log_custom, label='Ada Custom Log (mantissa/exponent)', color='blue')
plt.plot(x_builtin, log_builtin, label='Ada Built-in Log', color='green')
plt.plot(x_custom, log_numpy, label='Python numpy.log', color='red', linestyle='--')

plt.xlabel('x')
plt.ylabel('ln(x)')
plt.title('Comparison of Natural Logarithm Calculations')
plt.legend()
plt.grid(True)
plt.show()
