class_name star_controller
extends Node2D

var close_attack_domain: Area2D
var camera: cam

@export var interval_max: float
@export var interval_min: float

var attack_interval_timer: Timer
enum attack_type {RANGED, CLOSE}

var in_close_range: bool = false
var attacks: Array
var close_attacks: Array
var ranged_attacks: Array
var prev_attack: Node2D

signal attack_finished
signal attack_started

func _ready() -> void:
	camera = get_tree().get_first_node_in_group("camera") as cam
	close_attack_domain = owner.get_node("close_domain") as Area2D
	attacks = get_children()
	attack_interval_timer = Timer.new()
	attack_interval_timer.autostart = true
	attack_interval_timer.one_shot = true
	random_interval_time()
	add_child(attack_interval_timer)
	
	for atck in attacks:
		if not "type" in atck:
			continue
		
		if atck.type == attack_type.RANGED:
			ranged_attacks.append(atck)
		else:
			close_attacks.append(atck)

	
	attack_interval_timer.timeout.connect(on_interval_timer_timeout)
	attack_finished.connect(on_attack_finished)


func random_interval_time():
	attack_interval_timer.wait_time = \
	randf_range(interval_min, interval_max)
	print(attack_interval_timer.wait_time)


func on_interval_timer_timeout():
	in_close_range = false
	
	var close_bodies = close_attack_domain.get_overlapping_bodies()
	for body in close_bodies:
		if body is CharacterBody2D and body.name == "player":
			in_close_range = true
	
	var attack: Node2D = choose_attack()
	if not attack: 
		attack_interval_timer.stop()
		on_attack_finished()
		return
		
	if attack.has_method("execute"):
		attack.execute()



func on_attack_finished():
	print("as it wasssssssss")
	random_interval_time()
	attack_interval_timer.start()


func choose_attack():
	var type
	if in_close_range:
		type = close_attacks
	else:
		type = ranged_attacks
	
	if not type:
		print("no this type of attack")
	else:
		var random_attack: Node2D = type.pick_random()
		return random_attack

	#while true:
		#var random_attack: Node2D = type.pick_random()
		#if random_attack != prev_attack:
			#prev_attack = random_attack
			#return random_attack
