#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_DOMAIN_ID=11
export ROS_LOCALHOST_ONLY=0
export TURTLEBOT3_MODEL=waffle_pi
source install/setup.bash
ros2 run inspection_task goal_sequence --ros-args -p use_sim_time:=false --params-file robot/objetivos.yaml
