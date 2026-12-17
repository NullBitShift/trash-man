class_name  Player
extends CharacterBody2D

signal first_movement()
signal trash_picked_up(data: TrashData)
signal collection_full()

@export var collection_component: CollectionComponent
@export var player_controller: PlayerController

func _ready() -> void:
	player_controller.first_movement.connect(_on_player_first_movement)
	collection_component.trash_picked_up.connect(_on_first_piece_collected)
	collection_component.collection_full.connect(_on_collection_full)

func _on_collection_full() -> void:
	collection_full.emit()

func _on_first_piece_collected(data: TrashData) -> void:
	trash_picked_up.emit(data)

func _on_player_first_movement() -> void:
	first_movement.emit()
