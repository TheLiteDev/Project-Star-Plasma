class_name movement_base
extends Node

var player: CharacterBody2D
var anchored: bool = false

var x_input: float = Input.get_axis("left", "right")
var y_input: float = Input.get_axis("up", "down")

enum states {IDLE, MOVING, JUMPING, FALLING, ROLLING}

signal movement_state_changed(new_state: states)

var movement_state: states


func _ready() -> void:
	player = owner as CharacterBody2D


func _physics_process(delta: float) -> void:
	x_input = Input.get_axis("left", "right")
	y_input = Input.get_axis("up", "down")


func change_state(new_state: states):
	if new_state == movement_state:
		return
	
	movement_state = new_state
	movement_state_changed.emit()
