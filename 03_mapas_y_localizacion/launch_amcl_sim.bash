#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
export TURTLEBOT3_MODEL=burger
ros2 launch ../Worlds/scripts/amcl.launch.py use_sim_time:=True map:=../Worlds/TD_n1.yaml
