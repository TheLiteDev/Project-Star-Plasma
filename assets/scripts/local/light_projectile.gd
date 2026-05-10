extends Node2D

@onready var life_timer: Timer = $life_timer


var direction: Vector2 = Vector2.ZERO
var speed: float = 500.0
var creator: Node2D
var life_time: float:
	set(new_val):
		if new_val <= 0:
			return
		
		life_timer.wait_time = new_val

func _ready() -> void:
	life_timer.timeout.connect(on_life_timer_end)


func on_life_timer_end():
	queue_free()

func _physics_process(delta):
	global_position += direction * speed * delta


func on_hit_register(hit: plr_hurtbox):
	if creator and creator.has_method("on_hit_register"):
		creator.on_hit_register(hit)
