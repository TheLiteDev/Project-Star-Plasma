class_name light_beam
extends star_controller

@export var damage: int
@export var stun_dur: float

var type: int = attack_type.RANGED
var hitbox: Hitbox
var controller: star_controller


func _ready() -> void:
	hitbox = get_node("Hitbox")
	controller = get_parent()


func execute():
	controller.attack_started.emit()
	hitbox.enable_hitbox()
	spin_beam()


func on_hit_register(hit: plr_hurtbox):
	hit.on_got_hit(damage)
	hit.knockback(owner, 1, 500)


func spin_beam():
	var tween = create_tween()
	var tween_dur: float = 1.0
	controller.camera.screen_shake(10, tween_dur)
	tween.tween_property(self, "rotation", rotation + TAU, tween_dur).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
	await tween.finished
	hitbox.disable_hitbox()
	controller.attack_finished.emit()
