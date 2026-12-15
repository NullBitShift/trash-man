class_name PlayerController
extends Node

signal first_movement()

@export var player_speed: float = 200.0
@export var player_base_node: CharacterBody2D
@export var current_strategy: MovementStrategy
@export var collision_margin: float = 8.0

var play_area: Polygon2D
var bounds: Rect2
var has_moved: bool = false

func _ready() -> void:
	await get_tree().process_frame
	play_area = get_tree().get_first_node_in_group("play_area") as Polygon2D
	if not play_area:
		push_error("PlayerController: No Polygon2D in the 'play_area' group was found.")
		return
	setup_play_area()

func _physics_process(delta: float) -> void:
	var input_vector := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

	if current_strategy:
		player_base_node.velocity = current_strategy.calculate_velocity(
			player_base_node.velocity,
			input_vector,
			delta
		)

	if not has_moved and input_vector != Vector2.ZERO:
		has_moved = true
		first_movement.emit()

	player_base_node.move_and_slide()

	if play_area:
		keep_player_within_bounds()

func keep_player_within_bounds() -> void:
	player_base_node.global_position.x = clamp(
		player_base_node.global_position.x,
		bounds.position.x + collision_margin,
		bounds.end.x - collision_margin
	)
	player_base_node.global_position.y = clamp(
		player_base_node.global_position.y,
		bounds.position.y + collision_margin,
		bounds.end.y - collision_margin
	)

func setup_play_area() -> void:
	var min_point := play_area.polygon[0]
	var max_point := play_area.polygon[0]

	for point in play_area.polygon:
		min_point = min_point.min(point)
		max_point = max_point.max(point)

	bounds = Rect2(
		play_area.to_global(min_point),
		max_point - min_point
	)
