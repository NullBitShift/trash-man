extends Timer

@export var spawn_interval: float = 5.0
@export var trash_scene: PackedScene
@export var trash_data_choices: Array[TrashData]
@export var play_area: Polygon2D

@onready var trash_container: Node2D = $SpawnedTrash

var has_spawned_followup_trash: bool = false
var normal_spawning_started: bool = false

func resume_normal_spawning(_data: TrashData) -> void:
	if normal_spawning_started:
		return
	normal_spawning_started = true
	start_spawn_timer()

func spawn_followup_trash(_data: TrashData) -> void:
	if has_spawned_followup_trash:
		return
	has_spawned_followup_trash = true
	start_tutorial_spawn()

func _ready() -> void:
	start_tutorial_spawn()

func start_tutorial_spawn() -> void:
	wait_time = 0.1
	one_shot = true
	start()

func pick_random_trash_data() -> TrashData:
	return trash_data_choices[randi() % trash_data_choices.size()]

func start_spawn_timer() -> void:
	wait_time = spawn_interval
	one_shot = false
	start()

func _on_spawn_timer_timeout() -> void:
	var spawn_point: Vector2 = play_area.get_random_spawn_point()
	var trash_instance: Trash = trash_scene.instantiate()
	var trash_data: TrashData = pick_random_trash_data()
	trash_instance.position = spawn_point
	trash_instance.trash_data = trash_data
	trash_container.add_child(trash_instance)
	if not normal_spawning_started:
		trash_instance.show_tutorial_hint()
