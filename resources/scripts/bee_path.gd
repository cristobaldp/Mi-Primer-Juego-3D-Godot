extends Path3D

# Velocidad del movimiento (editable desde el Inspector)
@export var speed: int = 3


# Se ejecuta en cada frame
func _process(delta):
	# Avanza el objeto por el camino
	$PathFollow3D.progress += speed * delta
