import math
import time

import rclpy
from geometry_msgs.msg import PoseStamped, PoseWithCovarianceStamped, Twist
from rclpy.node import Node
from rclpy.qos import DurabilityPolicy, QoSProfile


class GoalSequence(Node):

    def __init__(self):
        super().__init__('goal_sequence')
        self.declare_parameter('goals', [0.5, 0.5])
        values = self.get_parameter('goals').value
        self.goals = [(values[i], values[i + 1]) for i in range(0, len(values), 2)]
        self.index = 0
        self.robot_x = None
        self.robot_y = None
        self.sent = False
        self.goal_pub = self.create_publisher(PoseStamped, '/goal_pose', 10)
        pose_qos = QoSProfile(depth=1, durability=DurabilityPolicy.TRANSIENT_LOCAL)
        self.create_subscription(PoseWithCovarianceStamped, '/amcl_pose', self.on_pose, pose_qos)
        self.create_subscription(Twist, '/cmd_vel', self.on_cmd_vel, 10)
        self.get_logger().info('Esperando la pose inicial')

    def on_pose(self, msg):
        self.robot_x = msg.pose.pose.position.x
        self.robot_y = msg.pose.pose.position.y
        if not self.sent:
            self.send_goal()

    def send_goal(self):
        x, y = self.goals[self.index]
        goal = PoseStamped()
        goal.header.frame_id = 'map'
        goal.pose.position.x = x
        goal.pose.position.y = y
        goal.pose.orientation.w = 1.0
        self.goal_pub.publish(goal)
        self.sent = True
        self.get_logger().info(f'Objetivo {self.index + 1}/{len(self.goals)} enviado: ({x}, {y})')

    def on_cmd_vel(self, msg):
        if not self.sent or self.index == len(self.goals) or self.robot_x is None:
            return
        x, y = self.goals[self.index]
        stopped = msg.linear.x == 0.0 and msg.angular.z == 0.0
        if stopped and math.hypot(x - self.robot_x, y - self.robot_y) < 0.75:
            self.get_logger().info(f'Objetivo {self.index + 1} alcanzado')
            self.index += 1
            if self.index < len(self.goals):
                time.sleep(1.0)
                self.send_goal()
            else:
                self.get_logger().info('Secuencia terminada')


def main():
    rclpy.init()
    rclpy.spin(GoalSequence())
