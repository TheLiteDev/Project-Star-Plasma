extends Camera2D

@export var player: CharacterBody2D

var def_pos: Vector2
var def_zoom: Vector2

enum camera_mode_type {CUSTOM, DEFAULT, AUTO}
var camera_mode: int
var anchored: bool = false


signal move_finished
signal camera_mode_changed


func _ready() -> void:
	def_pos = position
	def_zoom = zoom
	camera_mode = camera_mode_type.DEFAULT
	
	camera_mode_changed.connect(on_camera_mode_changed)


func move_to_pos(target, dur):
	if not target is Vector2:
		return
	if camera_mode != camera_mode_type.CUSTOM:
		print("ass")
		return
	
	var pos: Vector2 = target
	var duration: float = dur
	var tween = create_tween()
	tween.tween_property(self,"position", pos, duration)
	
	await tween.finished
	move_finished.emit()


func move_to_obj(target, dur):
	if not target is Node2D:
		return
	
	var obj: Node2D = target
	var duration: float = dur
	var obj_pos: Vector2 = obj.global_position
	var tween = create_tween()
	tween.tween_property(self,"position", obj_pos, duration)
	
	await tween.finished
	move_finished.emit()


func zoom_to(value: float, tween_dur: float):
	var zoom_val: Vector2 = zoom + Vector2(value, value)
	var tween = create_tween()
	tween.tween_property(self, "zoom", zoom_val, tween_dur)


func reset_camera(tween_dur: float):
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "zoom", def_zoom, tween_dur)
	tween.tween_property(self, "position", def_pos, tween_dur)
	camera_mode = camera_mode_type.DEFAULT
	

func change_cam_mode(mode: int):
	if camera_mode == mode:
		return
	camera_mode = mode
	camera_mode_changed.emit()



func on_camera_mode_changed():
	if camera_mode == camera_mode_type.CUSTOM:
		# 1. Disable smoothing immediately to stop the interpolation buffer
		var current_global_pos = global_position
		self.reparent(owner)
		global_position = current_global_pos
		position_smoothing_enabled = false
	else:
		print('fah')
		move_to_obj(player, 1)
		await move_finished
		self.reparent(player)
		await get_tree().create_timer(0.1).timeout
		position = def_pos
		position_smoothing_enabled = true
