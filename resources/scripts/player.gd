extends CharacterBody3D
class_name Player
signal dead_finished
var isDead := false
var jumping := false

# Indica si el jugador puede moverse (al inicio no)
var can_move: bool = false

# Ejes de movimiento (teclado)
var axis: Vector2

# Vector de rotación
var rot: Vector3

# Ángulo de rotación
var angle: float

# Constantes de movimiento
const SPEED: float = 12
const GRAVITY: float = 2
const JUMP: int = 30


# Se ejecuta cada frame
func _process(_delta):
	if isDead:
		return
	match can_move:
		true:
			motion_ctrl()


# Detecta la entrada de teclado (salto)
func _input(event):
	# Solo puede saltar si está en el suelo y se pulsa Enter / Espacio
	if is_on_floor() and event.is_action_pressed("jump"):
		jumping = true
		$AnimationPlayer.play("Jump")
		velocity.y = JUMP
		$AudioJump.play()
		jumping = false


# Devuelve la dirección pulsada normalizada
func get_axis() -> Vector2:
	axis.x = int(Input.is_action_pressed("move_right")) - int(Input.is_action_pressed("move_left"))
	axis.y = int(Input.is_action_pressed("move_forward")) - int(Input.is_action_pressed("move_back"))
	return axis.normalized()


# Control principal de movimiento, rotación y animaciones
func motion_ctrl() -> void:

	''' MOVIMIENTO '''
	velocity.x = get_axis().x * SPEED
	velocity.y -= GRAVITY
	velocity.z = get_axis().y * -SPEED

	''' ROTACIÓN '''
	if not get_axis().x == 0 or not get_axis().y == 0:
		angle = atan2(get_axis().x, -get_axis().y)
		rot = get_rotation()
		rot.y = angle
		set_rotation(rot)

	move_and_slide()

	''' ANIMACIONES '''
	match is_on_floor():
		true:
			if not get_axis().x == 0 or not get_axis().y == 0:
				$AnimationPlayer.play("Run")
				$GPUParticles3D.emitting = true
			else:
				$AnimationPlayer.play("Idle")
				$GPUParticles3D.emitting = false
		false:
			if velocity.y > 0:
				$AnimationPlayer.play("Jump_Idle")
				$GPUParticles3D.emitting = false
	
				
# Se ejecuta cuando termina una animación
func _on_animation_player_animation_finished(anim_name):
	match anim_name:
		"Wave":
			can_move = true
			
