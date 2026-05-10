class_name star_dust
extends star_controller

@export var damage: int
@export var stun_dur: float
@export var effect_delay: float

var type: int = attack_type.CLOSE
var hitbox: Hitbox
var controller: Node2D


func _ready() -> void:
	hitbox = get_node("Hitbox")
	controller = get_parent()


func execute():
	controller.attack_started.emit()
	hitbox.enable_hitbox()
	await get_tree().create_timer(1).timeout
	hitbox.disable_hitbox()
	controller.attack_finished.emit()


func on_hit_register(hit: plr_hurtbox):
	hit.on_got_hit(damage)
	hit.knockback(owner, 1, 500)
