#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
ros2 run nav2_map_server map_server --ros-args -p yaml_filename:=../Worlds/TD_n1.yaml -p use_sim_time:=true
