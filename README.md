# Ada Natural Logarithm Approximation Project

This project implements and compares different natural logarithm (`ln`) calculation methods:

- Custom Ada log function using bitwise mantissa-exponent extraction and 5-term Taylor series.
- Ada built-in logarithm from `Ada.Numerics.Elementary_Functions`.
- Python's `numpy.log` for reference.

## Files

- `float_logarithm_util.ads` and `.adb`: Ada package with custom log implementation.
- `test_log_range.adb`: Ada program to generate log values for range 0.1 to 10.
- `plot_logs.py`: Python script to read Ada outputs and plot all three logs.
- `custom_log_output.txt`, `builtin_log_output.txt`: generated Ada output files.

## Build and Run Ada Code

gcc -c float_logarithm_util.adb
gcc -c test_log_range.adb
gnatmake test_log_range
./test_log_range
python3 plot_logs.py