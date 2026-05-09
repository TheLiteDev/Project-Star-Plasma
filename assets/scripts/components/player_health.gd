class_name plr_health
extends Node


@export var max_health: int = 100
@export var curr_health: int = 100


func take_damage(dmg):
	print("got damaged")
	
	if curr_health - dmg <= 0:
		curr_health = 0
		on_death()
	else:
		curr_health -= dmg


func on_death():
	print("player died")
