import math

import rclpy
from geometry_msgs.msg import PoseStamped, PoseWithCovarianceStamped, Twist
from rclpy.node import Node
from rclpy.qos import DurabilityPolicy, QoSProfile


class GoToGoal(Node):

    def __init__(self):
        super().__init__('go_to_goal')
        self.declare_parameter('x', 0.5)
        self.declare_parameter('y', 0.5)
        self.goal_x = self.get_parameter('x').value
        self.goal_y = self.get_parameter('y').value
        self.robot_x = None
        self.robot_y = None
        self.sent = False
        self.arrived = False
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
        goal = PoseStamped()
        goal.header.frame_id = 'map'
        goal.pose.position.x = self.goal_x
        goal.pose.position.y = self.goal_y
        goal.pose.orientation.w = 1.0
        self.goal_pub.publish(goal)
        self.sent = True
        self.get_logger().info(f'Objetivo enviado: ({self.goal_x}, {self.goal_y})')

    def on_cmd_vel(self, msg):
        if not self.sent or self.arrived or self.robot_x is None:
            return
        stopped = msg.linear.x == 0.0 and msg.angular.z == 0.0
        distance = math.hypot(self.goal_x - self.robot_x, self.goal_y - self.robot_y)
        if stopped and distance < 0.75:
            self.arrived = True
            self.get_logger().info('Objetivo alcanzado')


def main():
    rclpy.init()
    rclpy.spin(GoToGoal())
