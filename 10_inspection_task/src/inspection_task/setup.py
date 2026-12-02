from setuptools import setup

setup(
    name='inspection_task',
    version='1.0.0',
    packages=['inspection_task'],
    data_files=[
        ('share/ament_index/resource_index/packages', ['resource/inspection_task']),
        ('share/inspection_task', ['package.xml']),
    ],
    install_requires=['setuptools'],
    entry_points={
        'console_scripts': [
            'go_to_goal = inspection_task.go_to_goal:main',
            'goal_sequence = inspection_task.goal_sequence:main',
        ],
    },
)
