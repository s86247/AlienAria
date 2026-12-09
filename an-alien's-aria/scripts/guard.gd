extends CharacterBody2D

@export_range(1.0, 500.0, 1.0) var speed: float = 100.0
@export var patrol_left: float = -200.0
@export var patrol_right: float = 200.0
@export var ignore_body: PhysicsBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var patrol_center_x: float = position.x

var moving_right: bool = true


func _ready() -> void:
	if is_instance_valid(ignore_body):
		add_collision_exception_with(ignore_body)


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	var left: float = patrol_center_x + minf(patrol_left, patrol_right)
	var right: float = patrol_center_x + maxf(patrol_left, patrol_right)
	var target: float = right if moving_right else left

	if absf(target - position.x) < 0.05:
		moving_right = not moving_right
		target = right if moving_right else left

	sprite.flip_h = moving_right
	velocity.x = clampf((target - position.x) / delta, -speed, speed)
	move_and_slide()
	update_animation()
	
func update_animation():
	if absf(velocity.x) > 0:
		sprite.play("walk")

	else:
		sprite.play("idle")
