#!/bin/bash
source /opt/ros/humble/setup.bash
unset ROS_LOCALHOST_ONLY
export ROS_DOMAIN_ID=$1
export TURTLEBOT3_MODEL=burger
rviz2 -d ../Worlds/scripts/config_amcl.rviz
