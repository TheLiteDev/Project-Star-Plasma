class_name light_bullets
extends star_controller

@export var damage: int
@export var projectile_scene: PackedScene
@export var shoot_speed: float = 500.0
@export var shoot_count: int = 4
@export var shoot_interval: float = 0.2
@export var projectile_lifetime: float = 2

var controller: star_controller
var type: int = attack_type.RANGED
var player: CharacterBody2D
var shots_fired: int = 0
var shoot_timer: float = 0.0
var is_shooting: bool = false
var hitbox: Hitbox


func _ready():
	player = get_tree().get_first_node_in_group("player")
	controller = get_parent() as star_controller


func execute():
	controller.attack_started.emit()
	is_shooting = true
	shots_fired = 0
	shoot_timer = 0.0


func _physics_process(delta):
	if not is_shooting:
		return
	shoot_timer -= delta
	if shoot_timer <= 0.0:
		_shoot()
		shoot_timer = shoot_interval


func _shoot():
	if shots_fired >= shoot_count:
		is_shooting = false
		controller.attack_finished.emit()
		return
	var projectile = projectile_scene.instantiate()
	get_tree().current_scene.add_child(projectile)
	projectile.global_position = global_position
	projectile.direction = global_position.direction_to(player.global_position)
	projectile.speed = shoot_speed
	projectile.creator = self
	shots_fired += 1
	projectile.life_time = projectile_lifetime
	projectile.life_timer.start()
	
	controller.camera.screen_shake(20, 0.5)
	


func on_hit_register(hit: plr_hurtbox):
	hit.on_got_hit(damage)
	hit.knockback(owner, 0.1, 200)
