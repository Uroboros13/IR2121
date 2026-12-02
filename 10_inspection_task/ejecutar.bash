#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
source install/setup.bash
ros2 run inspection_task go_to_goal --ros-args -p use_sim_time:=true -p x:=$1 -p y:=$2
