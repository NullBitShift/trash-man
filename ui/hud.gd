class_name GameHUD
extends CanvasLayer

@export var coin_amount: Label
@export var movement_prompt: PanelContainer

func bind_progression_data(progress_data: ProgressionData) -> void:
	coin_amount.text = str(progress_data.coins)
	progress_data.coins_changed.connect(_on_coins_changed)

func _on_coins_changed(new_amount: int) -> void:
	coin_amount.text = str(new_amount)

func dismiss_movement_prompt() -> void:
	await get_tree().create_timer(0.4).timeout
	movement_prompt.hide()
