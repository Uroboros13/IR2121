#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
unset ROS_DOMAIN_ID
ros2 bag play $1
