# Inspection task

Paquete de ROS 2 para que un TurtleBot3 waffle_pi navegue solo a uno o varios puntos con Nav2.

1 - go_to_goal: va a un punto y avisa cuando llega.  
2 - goal_sequence: recorre una lista de puntos, uno detrás de otro.

Todo se lanza desde esta carpeta, una terminal por paso. Coordenadas con decimales (1.0, no 1).

## Compilar

1 - ./compilar.bash

## Simulación

1 - simulacion/1_simulacion.bash  
2 - simulacion/2_navegacion.bash  
3 - simulacion/3_pose_inicial.bash  
4 - Un punto: ./ejecutar.bash 0.55 0.55  
5 - Varios puntos: ./ejecutar_secuencia.bash (puntos en simulacion/objetivos.yaml)

## Simulación en el edificio TD

En cada terminal: source /opt/ros/humble/setup.bash, export ROS_LOCALHOST_ONLY=1 y export TURTLEBOT3_MODEL=waffle_pi.

1 - ros2 launch turtlebot3_gazebo empty_world.launch.py  
2 - ros2 run gazebo_ros spawn_entity.py -entity TD_n1 -file $PWD/../Worlds/models/TD_n1/model.sdf -x 0 -y 0 -z 0  
3 - En Gazebo, mover el robot (tecla T) dentro del pasillo o la rotonda  
4 - ros2 launch turtlebot3_navigation2 navigation2.launch.py use_sim_time:=True map:=$PWD/mapa_sim/TD_n1.yaml  
5 - En RViz, 2D Pose Estimate donde está el robot, hasta que el láser coincida con las paredes  
6 - Un punto: ./ejecutar.bash X Y  
7 - Varios puntos: source install/setup.bash y ros2 run inspection_task goal_sequence --ros-args -p use_sim_time:=true --params-file robot/objetivos.yaml

## Robot real

En proceso.

El uso de IA está en DECLARACION_IA.md.
