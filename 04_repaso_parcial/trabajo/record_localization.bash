#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
ros2 bag record /map /clock /tf /tf_static /robot_description /amcl_pose /particle_cloud /odom /scan
