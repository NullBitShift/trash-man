class_name  Player
extends CharacterBody2D

signal first_movement()
signal item_collected(data: TrashData)
signal collection_full()

@export var collection_component: CollectionComponent
@export var player_controller: PlayerController

func _ready() -> void:
	player_controller.first_movement.connect(_on_player_first_movement)
	collection_component.item_collected.connect(_on_first_item_collected)
	collection_component.collection_full.connect(_on_collection_full)

func _on_collection_full() -> void:
	collection_full.emit()

func _on_first_item_collected(data: TrashData) -> void:
	item_collected.emit(data)

func _on_player_first_movement() -> void:
	first_movement.emit()
