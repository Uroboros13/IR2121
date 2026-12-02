#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_DOMAIN_ID=11
export ROS_LOCALHOST_ONLY=0
export TURTLEBOT3_MODEL=waffle_pi
ros2 launch turtlebot3_navigation2 navigation2.launch.py use_sim_time:=False map:=$PWD/mapa_sim/TD_n1.yaml
