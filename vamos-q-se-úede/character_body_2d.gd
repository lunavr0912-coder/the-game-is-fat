extends CharacterBody2D

@export var speed: float = 200.0
@export var jump_force: float = 400.0
@export var gravity: float = 900.0

func _physics_process(delta):
	# Aplicar gravedad
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		if Input.is_action_just_pressed("salto"):
			velocity.y = -jump_force

	# Movimiento horizontal
	var direction = 0
	if Input.is_action_pressed("derecha"):
		direction += 1
		$AnimatedSprite2D.flip_h = false
	if Input.is_action_pressed("izquierda"):
		direction -= 1
		$AnimatedSprite2D.flip_h = true

	velocity.x = direction * speed

	# --- Animaciones ---
	if Input.is_action_just_pressed("atacar"):
		$AnimatedSprite2D.play("atacar")
	elif $AnimatedSprite2D.animation != "atacar" or !$AnimatedSprite2D.is_playing():
		if direction != 0:
			if $AnimatedSprite2D.animation != "caminar":
				$AnimatedSprite2D.play("caminar")
		elif is_on_floor():
			if $AnimatedSprite2D.animation != "quieto":
				$AnimatedSprite2D.play("quieto")

	# Mover el personaje
	move_and_slide()



var attacking = false
