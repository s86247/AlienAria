extends Node2D

const DETECTION_RANGE := 240.0
const DETECTION_HEIGHT := 95.0
const DETECTION_TIME := 0.78

@onready var player: CharacterBody2D = $Player
@onready var guard: CharacterBody2D = $GuardZone/Guard
@onready var sprite: AnimatedSprite2D = $Player/AnimatedSprite2D

var alert := 0.0
var game_over := false
var status: Label
var result: CenterContainer


func _ready() -> void:
	player.global_position = $SpawnPoint.global_position
	_build_feedback()


func _physics_process(delta: float) -> void:
	if game_over:
		return
	var guard_feet := guard.global_position
	var separation := player.global_position - (guard_feet + Vector2(0, -64))
	if absf(separation.x) < 28.0 and absf(separation.y) < 105.0:
		_end_run()
		return

	if can_see_player():
		alert = minf(1.0, alert + delta / DETECTION_TIME)
	else:
		alert = maxf(0.0, alert - delta * 1.6)

	if alert >= 1.0:
		_end_run()
	else:
		status.text = "Detected: %d%%" % int(alert * 100.0) if alert > 0.0 else "A / D: Move     Space: Jump"


func can_see_player() -> bool:
	var eye := guard.global_position + Vector2(0, -94)
	var offset := player.global_position - eye
	var facing := 1.0 if bool(guard.get("moving_right")) else -1.0
	if offset.x * facing < 0.0 or absf(offset.x) > DETECTION_RANGE or absf(offset.y) > DETECTION_HEIGHT:
		return false
	var query := PhysicsRayQueryParameters2D.create(eye, player.global_position, 1, [player.get_rid(), guard.get_rid()])
	return get_world_2d().direct_space_state.intersect_ray(query).is_empty()


func _end_run() -> void:
	if game_over:
		return
	game_over = true
	player.set_physics_process(false)
	guard.set_physics_process(false)
	player.velocity = Vector2.ZERO
	guard.velocity = Vector2.ZERO
	sprite.play("game_over")
	status.hide()
	result.show()


func _unhandled_key_input(event: InputEvent) -> void:
	if game_over and event is InputEventKey and event.pressed and not event.echo and event.physical_keycode == KEY_R:
		get_viewport().set_input_as_handled()
		get_tree().call_deferred("reload_current_scene")


func _build_feedback() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)

	status = Label.new()
	status.position = Vector2(26, 22)
	status.add_theme_font_size_override("font_size", 25)
	status.add_theme_color_override("font_outline_color", Color.BLACK)
	status.add_theme_constant_override("outline_size", 6)
	status.text = "A / D: Move     Space: Jump"
	layer.add_child(status)

	result = CenterContainer.new()
	result.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(result)
	result.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(470, 170)
	result.add_child(panel)
	var text := Label.new()
	text.text = "GAME OVER\nThe guard caught you.\nPress R to restart."
	text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	text.add_theme_font_size_override("font_size", 30)
	panel.add_child(text)
	result.hide()
