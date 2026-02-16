extends StaticBody3D

# Se ejecuta cuando el jugador entra en el área del cubo
func _on_area_3d_body_entered(body):
	# Comprobamos si el cuerpo es el jugador
	if body is Player:
		# Reproducimos la animación de destrucción
		$AnimationPlayer.play("Destroy")
		
		# Desactivamos la colisión
		$CollisionShape3D.disabled = true
		
		# Activamos las partículas
		$GPUParticles3D.emitting = true
		
		# Eliminamos el área para que no se active más veces
		$Area3D.queue_free()
		
		# Reproducimos el sonido de impacto
		$AudioHit.play()


# Se ejecuta cuando termina una animación
func _on_animation_player_animation_finished(anim_name):
	match anim_name:
		"Destroy":
			queue_free()
