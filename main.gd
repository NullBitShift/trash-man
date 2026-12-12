extends Node

@export var progression_data: ProgressionData
@onready var hud: GameHUD = $HUD

func _ready() -> void:
	hud.bind_progression_data(progression_data)