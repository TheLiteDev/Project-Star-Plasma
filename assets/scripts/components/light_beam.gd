class_name light_beam
extends star_controller

@export var damage: int
@export var stun_dur: float

var type: int = attack_type.RANGED
var hitbox: Hitbox
var controller: Node2D


func _ready() -> void:
	hitbox = get_node("Hitbox")
	controller = get_parent()


func execute():
	controller.attack_started.emit()
	hitbox.enable_hitbox()
	spin_beam()
	await get_tree().create_timer(1).timeout
	hitbox.disable_hitbox()
	controller.attack_finished.emit()


func on_hit_register(hit: plr_hurtbox):
	hit.on_got_hit(damage)
	hit.knockback(owner, 1, 500)


func spin_beam():
	var tween = create_tween()
	tween.tween_property(self, "rotation", rotation + TAU, 1.0).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
