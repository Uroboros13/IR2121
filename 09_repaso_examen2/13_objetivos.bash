#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
export TURTLEBOT3_MODEL=waffle_pi
ros2 action send_goal /navigate_to_pose nav2_msgs/action/NavigateToPose "{pose: {header: {frame_id: map}, pose: {position: {x: -0.55, y: -0.55, z: 0.0}, orientation: {z: 0.0, w: 1.0}}}}"
ros2 action send_goal /navigate_to_pose nav2_msgs/action/NavigateToPose "{pose: {header: {frame_id: map}, pose: {position: {x: 0.55, y: 0.55, z: 0.0}, orientation: {z: 0.707, w: 0.707}}}}"
ros2 action send_goal /navigate_to_pose nav2_msgs/action/NavigateToPose "{pose: {header: {frame_id: map}, pose: {position: {x: 1.60, y: -0.50, z: 0.0}, orientation: {z: 0.0, w: 1.0}}}}"
ros2 action send_goal /navigate_to_pose nav2_msgs/action/NavigateToPose "{pose: {header: {frame_id: map}, pose: {position: {x: 0.55, y: -0.55, z: 0.0}, orientation: {z: 1.0, w: 0.0}}}}"
ros2 action send_goal /navigate_to_pose nav2_msgs/action/NavigateToPose "{pose: {header: {frame_id: map}, pose: {position: {x: -2.00, y: -0.50, z: 0.0}, orientation: {z: 1.0, w: 0.0}}}}"
