class_name CollectionComponent
extends Area2D

signal trash_picked_up(data: TrashData)
signal collection_full()

@export var collection_marker: Marker2D
@export var thrown_trash_scene: PackedScene
@export var held_item: Sprite2D
@export var trash_collection: CollectionData

func _ready() -> void:
	if not trash_collection:
		trash_collection = CollectionData.new()
	_update_held_item()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("trash"):
		call_deferred("collect_trash", area as Trash)
	elif area.is_in_group("trash_can"):
		call_deferred("deposit_trash", area as TrashCan)

func collect_trash(trash: Trash) -> void:
	if trash_collection.is_collection_full(): 
		if held_item:
			await _play_full_feedback()
		collection_full.emit()
		return
	
	trash_collection.add_incoming_trash()

	if not trash.picked_up.is_connected(_on_trash_picked_up):
		trash.picked_up.connect(_on_trash_picked_up, CONNECT_ONE_SHOT)
	trash.pickup(collection_marker)

func deposit_trash(trash_can: TrashCan) -> void:
	if trash_collection.is_empty() or trash_can.is_in_cooldown():
		return

	var item = trash_collection.get_top_trash()
	if trash_can.deposit_trash(item, global_position, thrown_trash_scene):
		trash_collection.remove_trash()
		_update_held_item()
		
func _update_held_item() -> void:
	var top_trash = trash_collection.get_top_trash()
	held_item.texture = top_trash.icon if top_trash else null

func _on_trash_picked_up(data: TrashData) -> void:
	trash_collection.add_trash(data)
	_update_held_item()
	trash_picked_up.emit(data)

func _play_full_feedback() -> void:
	if not held_item:
		return

	var tween := create_tween()
	var original_scale: Vector2 = held_item.scale
	var new_scale: Vector2 = original_scale * Vector2(1.5, 1.5)
	for i in range(2):
		tween.tween_property(held_item, "scale", new_scale, 0.2).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(held_item, "modulate", Color.RED, 0.2).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tween.chain().tween_property(held_item, "scale", original_scale, 0.2).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tween.parallel().tween_property(held_item, "modulate", Color.WHITE, 0.2).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	await tween.finished
		