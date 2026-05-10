class_name space_movement
extends movement_base
@export var speed: float = 400
var can_roll: bool = true
var is_rolling: bool = false
var roll_timer: float = 0.0
var cooldown_timer: float = 0.0
@export var roll_dur: float = 0.2
@export var roll_cooldown_dur: float = 1.0
@export var roll_force: float = 1200.0

func move():
	if anchored:
		player.move_and_slide()
		return
	
	if not is_rolling:
		var target_velocity = Vector2(x_input, y_input).normalized() * speed
		var weight = 0.05
		player.velocity.x = lerp(player.velocity.x, target_velocity.x, weight)
		player.velocity.y = lerp(player.velocity.y, target_velocity.y, weight)
	
	player.move_and_slide()
	
	if Input.is_action_just_pressed("ui_accept"):
		var cam_mode: int = player.camera.camera_mode_type.CUSTOM
		player.camera.change_cam_mode(cam_mode)
	elif Input.is_action_just_pressed("ui_down"):
		var cam_mode: int = player.camera.camera_mode_type.DEFAULT
		player.camera.change_cam_mode(cam_mode)
		player.camera.move_to_pos(Vector2(10,11), 1)



func roll(delta):
	if is_rolling:
		roll_timer -= delta
		if roll_timer <= 0.0:
			is_rolling = false
			cooldown_timer = roll_cooldown_dur
			change_state(states.IDLE)
		return
	
	if not can_roll:
		cooldown_timer -= delta
		if cooldown_timer <= 0.0:
			can_roll = true
		return
	
	if Input.is_action_just_pressed("roll"):
		var direction = Vector2(x_input, y_input).normalized()
		if direction == Vector2.ZERO:
			return
		player.velocity = direction * roll_force
		is_rolling = true
		can_roll = false
		roll_timer = roll_dur
		change_state(states.ROLLING)

func _process(delta: float) -> void:
	move()
	roll(delta)
