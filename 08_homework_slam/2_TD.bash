#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
export TURTLEBOT3_MODEL=burger
ros2 run gazebo_ros spawn_entity.py -entity TD_n1 -file TD_n1/model.sdf -x 0 -y 0 -z 0
