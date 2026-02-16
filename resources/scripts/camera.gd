extends Camera3D

# Referencia al jugador (se asigna desde el Inspector)
@export var player: CharacterBody3D


# Se ejecuta al iniciar el nodo
func _ready():
	# Fijamos la altura de la cámara
	position.y = 9


# Se ejecuta en cada frame
func _process(_delta):
	# Seguimos al jugador en X
	position.x = player.position.x
	
	# Seguimos al jugador en Z con un pequeño offset hacia atrás
	position.z = player.position.z + 10
