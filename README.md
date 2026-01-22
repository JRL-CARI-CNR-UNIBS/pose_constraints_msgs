# pose_constraints_msgs

ROS 2 interface package providing message definitions for geometric pose constraints.

## Messages

- `pose_constraints_msgs/msg/GeometricConstraint`
- `pose_constraints_msgs/msg/GeometricConstraintArray`
- `pose_constraints_msgs/msg/PlanningInfo`

## Actions

- `pose_constraints_msgs/action/PlanWithConstraints`

## Build

From your ROS 2 workspace root:

```bash
colcon build --packages-select pose_constraints_msgs
```

Then source the workspace:

```bash
source install/setup.bash
```

## Compatibility

Designed to be compatible with ROS 2 Humble and Jazzy.
