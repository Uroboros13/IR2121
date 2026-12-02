#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
export TURTLEBOT3_MODEL=waffle_pi
ros2 launch nav2_bringup bringup_launch.py use_sim_time:=True map:=$PWD/$1 params_file:=/opt/ros/humble/share/turtlebot3_navigation2/param/humble/waffle_pi.yaml
