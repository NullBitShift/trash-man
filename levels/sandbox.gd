extends GameLevel

func _on_trash_can_trash_deposited(data: TrashData) -> void:
	trash_deposited.emit(data)
