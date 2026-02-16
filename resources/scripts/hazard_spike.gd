extends StaticBody3D

# Referencia automática a la GUI
@onready var gui: CanvasLayer = get_tree().get_first_node_in_group("GUI")


# Se ejecuta cuando el jugador entra en el área de los pinchos
func _on_area_3d_body_entered(body):
	# Si el cuerpo es el jugador, lanzamos el Game Over
	if body is Player:
		gui.get_node("FadeScreen/AnimationPlayer").play("FadeOut")
		
		
		
