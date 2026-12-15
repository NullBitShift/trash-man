extends Node

@export var progression_data: ProgressionData
@export var level: GameLevel

@onready var hud: GameHUD = $HUD

func _ready() -> void:
	hud.bind_progression_data(progression_data)
	level.trash_deposited.connect(_on_level_trash_deposited)
	level.first_movement.connect(hud.dismiss_movement_prompt)
	
func _on_level_trash_deposited(data: TrashData) -> void:
	progression_data.add_coins(data.point_value)
