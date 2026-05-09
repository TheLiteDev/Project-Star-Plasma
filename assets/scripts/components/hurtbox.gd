class_name plr_hurtbox
extends Area2D

@export var health_system: plr_health


var player: CharacterBody2D


var knockBack: Vector2
var knockback_timer: float


func  _ready() -> void:
	player = owner



func _physics_process(delta: float) -> void:
	if knockback_timer > 0.0:
		player.velocity = knockBack
		knockback_timer -= delta
		if knockback_timer <= 0.0:
			knockBack = Vector2.ZERO


func on_got_hit(damage: int):
	if health_system.has_method("take_damage"):
		health_system.take_damage(damage)


func stun(dur: float):
	var movement := owner.get_node("movement") as movement_base
	movement.anchored = true
	
	await get_tree().create_timer(dur).timeout
	movement.anchored = false



func knockback(attacker: CharacterBody2D, dur: float, force: float):
	var knockback_dir = (global_position - attacker.global_position).normalized()
	knockBack = knockback_dir * force
	knockback_timer = dur
	

func high_on_stardust(dur: float):
	stun(dur)
