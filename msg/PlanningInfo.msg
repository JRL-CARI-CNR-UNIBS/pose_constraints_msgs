# PlanningInfo.msg
# Additional planning metrics returned by the planner.

# Fraction of samples rejected by constraint checking (0.0 .. 1.0).
float64 rejection_rate

# Total wall-clock time spent sampling (seconds).
float64 overall_sampling_time

# Total wall-clock time spent planning (seconds).
float64 total_time

# Total number of iterations performed by the planner.
uint32 total_iterations
# Total number of samples rejected by constraint checking.
uint32 total_rejections
# Maximum time spent in a single iteration (seconds).
float64 max_iteration_time
# Minimum time spent in a single iteration (seconds).
float64 min_iteration_time
# Average time spent per iteration (seconds).
float64 average_iteration_time
# Total time spent rejecting samples (seconds).
float64 total_reject_time