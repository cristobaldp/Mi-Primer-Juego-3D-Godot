extends Area3D


# Se ejecuta cuando un cuerpo entra en el área de la moneda
func _on_body_entered(body):
	# Comprobamos si el cuerpo que ha entrado es el jugador
	if body is Player:
		# Sumamos 10 puntos a la puntuación global
		GLOBAL.score += 10
		
		# Eliminamos la malla visual de la moneda
		if $Coin:
			$Coin.queue_free()

		
		# Desactivamos la colisión para que no se pueda recoger otra vez
		$CollisionShape3D.disabled = true
		
		# Reproducimos el sonido de recoger moneda
		$AudioCoin.play()


# Se ejecuta cuando termina el sonido de la moneda
# Elimina completamente la moneda de la escena
func _on_audio_coin_finished():
	queue_free()
