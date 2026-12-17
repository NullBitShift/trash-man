extends GameLevel

func _on_trash_can_trash_deposited(data: TrashData) -> void:
	trash_deposited.emit(data)

func _on_player_first_movement() -> void:
	first_movement.emit()

func _on_trash_picked_up(data: TrashData) -> void:
	trash_picked_up.emit(data)

func _on_collection_full() -> void:
	collection_full.emit()
	
