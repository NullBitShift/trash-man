class_name  Player
extends CharacterBody2D

signal first_movement()

@export var player_controller: PlayerController

func _ready() -> void:
	player_controller.first_movement.connect(_on_player_first_movement)
	
func _on_player_first_movement() -> void:
	first_movement.emit()
