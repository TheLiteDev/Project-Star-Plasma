class_name space_movement
extends movement_base


@export var speed: float = 400


func move():
	if anchored:
		player.move_and_slide()
		return
	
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


func _process(delta: float) -> void:
	move()
