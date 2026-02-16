extends Area3D

# Referencia automática a la GUI (CanvasLayer en el grupo "GUI")
@onready var gui: CanvasLayer = get_tree().get_first_node_in_group("GUI")


# Se ejecuta cuando un cuerpo entra en el área de la abeja
func _on_body_entered(body):
	# Si el cuerpo es el jugador, lanzamos el Game Over
	if body is Player:
 		
			# 3. Lanzamos el FadeOut (Game Over)
		gui.get_node("FadeScreen/AnimationPlayer").play("FadeOut")
	
