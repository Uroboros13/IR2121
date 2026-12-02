#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
source install/setup.bash
ros2 run inspection_task goal_sequence --ros-args -p use_sim_time:=true --params-file simulacion/objetivos.yaml
