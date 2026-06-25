# Juego de Plataformas 3D

Juego de plataformas 3D desarrollado en Godot 4, donde el jugador debe avanzar por el nivel, recoger monedas y evitar obstáculos mientras intenta conseguir la máxima puntuación posible .

## Descripción

Este proyecto implementa la lógica principal de un videojuego 3D con mecánicas de movimiento, salto, colisiones, enemigos, objetos recogibles, cámara dinámica e interfaz de usuario .

La estructura del proyecto está planteada de forma modular, lo que facilita su mantenimiento, ampliación y adaptación a nuevas mecánicas en futuras versiones .

## Funcionalidades

- Movimiento del jugador con físicas y salto .
- Sistema de puntuación global mediante Singleton .
- Monedas coleccionables que aumentan la puntuación .
- Obstáculos y enemigos con detección de colisiones .
- Cámara dinámica que sigue al jugador durante la partida .
- Interfaz gráfica con marcador y sistema de Game Over .
- Animaciones, efectos visuales y sonidos .

## Tecnologías utilizadas

- Godot Engine 4 .
- GDScript .

## Estructura del proyecto

El proyecto está organizado en carpetas separadas por funcionalidad para mantener el código limpio y fácil de gestionar .

- `assets/`: modelos, animaciones y recursos visuales .
- `config/`: archivos de configuración del proyecto .
- `resources/`: scripts, audio, materiales y texturas .
- `scenes/`: escenas principales del juego .

## Scripts principales

- `Player.gd`: controla el movimiento, salto, gravedad y animaciones del jugador .
- `Coin.gd`: gestiona la recogida de monedas y la suma de puntos .
- `Global.gd`: almacena la puntuación global mediante un autoload .
- `Guid.gd`: actualiza la interfaz, marcador y transiciones .
- `Camera.gd`: sigue al jugador durante la partida .
- `HazardSpike.gd`: controla los pinchos como obstáculo .
- `Bee.gd`: gestiona la abeja como zona de peligro .
- `CubeWooden.gd`: controla la caja de madera destructible .
- `Level.gd`: inicializa el estado del nivel .

## Funcionamiento

1. El nivel se carga con la puntuación reiniciada .
2. El jugador se mueve por el escenario usando físicas y salto .
3. Las monedas incrementan la puntuación al ser recogidas .
4. Los obstáculos y enemigos activan el Game Over al producirse una colisión .
5. La cámara acompaña al jugador durante toda la partida .
6. La interfaz muestra el progreso y el estado de la partida en tiempo real .

## Escalabilidad

El proyecto está preparado para escalar de forma sencilla gracias a su organización modular .  
Cada mecánica está separada en scripts independientes, lo que permite añadir nuevos enemigos, plataformas, objetos coleccionables o sistemas de juego sin reescribir toda la lógica .  
Además, el uso de un Singleton para la puntuación y la separación entre escenas, recursos y scripts hace que el crecimiento del juego sea más limpio y sostenible .

## Posibles mejoras

- Añadir nuevos niveles .
- Incluir más tipos de enemigos y obstáculos .
- Implementar un sistema de vidas o temporizador .
- Añadir menú principal y pantalla de pausa .
- Mejorar el sistema de progresión con distintos objetivos .

## Autor

Cristóbal Delgado Peñaranda .
