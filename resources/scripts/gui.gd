extends CanvasLayer



# Se ejecuta en cada frame del juego.
# Actualiza el texto del marcador para mostrar la puntuación actual.
func _process(_delta):
	$Container/Score.text = "Score: " + str(GLOBAL.score)


# Se ejecuta cuando una animación COMIENZA.
# Si empieza la animación "FadeOut", se pausa el juego y suena el audio de Game Over.
func _on_animation_player_animation_started(anim_name):
	match anim_name:
		"FadeOut":
			get_tree().paused = true
			$AudioGameOver.play()


# Se ejecuta cuando una animación TERMINA.
# Si termina la animación "FadeIn", se reanuda el juego.
func _on_animation_player_animation_finished(anim_name):
	match anim_name:
		"FadeIn":
			get_tree().paused = false
	


# Se ejecuta cuando termina el sonido de Game Over.
# Recarga la escena actual para reiniciar el nivel.
func _on_audio_game_over_finished():
	get_tree().reload_current_scene()
