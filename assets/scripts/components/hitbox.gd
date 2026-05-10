class_name Hitbox
extends Area2D

var attack_move: Node2D
var collision: CollisionShape2D

func _ready() -> void:
	area_entered.connect(on_entered)
	attack_move = get_parent()
	collision = get_node("CollisionShape2D")


func on_entered(hit):
	if not hit is plr_hurtbox:
		return
	
	var player: CharacterBody2D = get_tree().get_first_node_in_group("player")
	var movement: movement_base = player.get_node("movement")
	
	if movement.movement_state == movement.states.ROLLING:
		return
	
	if attack_move.has_method("on_hit_register"):
		attack_move.on_hit_register(hit)


func disable_hitbox():
	collision.disabled = true


func enable_hitbox():
	collision.disabled = false
