#!/bin/bash
source /opt/ros/humble/setup.bash
unset ROS_LOCALHOST_ONLY
export ROS_DOMAIN_ID=$1
export TURTLEBOT3_MODEL=burger
ros2 launch ../Worlds/scripts/amcl.launch.py use_sim_time:=False map:=../Worlds/TD_n1.yaml
