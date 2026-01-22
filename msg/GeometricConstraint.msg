# GeometricConstraint.msg
# A single geometric constraint definition.
#
# Notes:
# - The meaning of the fields depends on the selected 'type'.
# - Unless otherwise specified by your node, all geometric quantities are expressed
#   in the coordinate frame given by 'frame_id'.

# Optional identifier
string name

# Reference frame in which the constraint parameters are expressed.
# This can be different for each constraint (e.g., different robot links / frames).
string frame_id

# Constraint type
uint8 PLANE=0
uint8 LINE=1
uint8 ANGLE=2
uint8 type

# -------------------------
# PLANE (used when type == PLANE)
# -------------------------
geometry_msgs/Point   plane_origin
geometry_msgs/Vector3 plane_normal

#(minimum allowed distance from plane)
float64               plane_tolerance 

# -------------------------
# LINE (used when type == LINE)
# -------------------------
geometry_msgs/Point   line_origin
geometry_msgs/Vector3 line_direction
#  (radius)
float64               line_max_distance

# -------------------------
# ANGLE (used when type == ANGLE)
# -------------------------
# Maximum allowed rotation about each axis (radians).
# For an unconstrained axis, use a negative sentinel value (e.g. -1.0).
geometry_msgs/Vector3 max_angle

# note: R_w_start.inverse()*R_w_tool = R_start_tool
# for each axis of R_start_tool (X,Y,Z) there is a constraints (max_angle = [max_angle_x, max_angle_y, max_angle_z])
