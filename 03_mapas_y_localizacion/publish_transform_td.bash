#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
ros2 run tf2_ros static_transform_publisher --x $1 --y $2 --z 0 --yaw $3 --frame-id map --child-frame-id odom
