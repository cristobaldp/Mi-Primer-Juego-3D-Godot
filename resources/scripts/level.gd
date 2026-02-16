extends Node3D

# Se ejecuta al entrar en el nivel
func _ready():
	# Reiniciamos la puntuación
	GLOBAL.score = 0
	
	# Pausamos el juego al comenzar
	get_tree().paused = true
