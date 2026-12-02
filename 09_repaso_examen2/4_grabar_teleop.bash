#!/bin/bash
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
ros2 bag record -o rosbag_teleop /clock /odom /scan /tf /tf_static /robot_description /imu /joint_states
