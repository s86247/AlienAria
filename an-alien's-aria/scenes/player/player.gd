
extends CharacterBody2D

@export var speed: float = 300.0
@export var jump_velocity: float = -500.0
@export var gravity: float = 980.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:

	# Apply gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Horizontal movement
	var direction = Input.get_axis("move_left", "move_right")

	velocity.x = direction * speed

	# Character direction
	if direction != 0:
		sprite.flip_h = direction < 0

	# Apply movement and collision
	move_and_slide()

	# Update animation
	update_animation(direction)


func update_animation(direction: float) -> void:

	if not is_on_floor():
		if sprite.animation != "jump" and sprite.animation != "jump_motion":
			sprite.play("jump")
		if sprite.animation == "jump" and not sprite.is_playing():
			sprite.play("jump_motion")

	elif direction != 0:
		sprite.play("walk")

	else:
		sprite.play("idle")
