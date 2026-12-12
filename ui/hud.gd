class_name GameHUD
extends CanvasLayer

@onready var coin_amount: Label = $CoinCounter/CoinAmount

func bind_progression_data(progress_data: ProgressionData) -> void:
	coin_amount.text = str(progress_data.coins)
	progress_data.coins_changed.connect(_on_coins_changed)

func _on_coins_changed(new_amount: int) -> void:
	coin_amount.text = str(new_amount)
