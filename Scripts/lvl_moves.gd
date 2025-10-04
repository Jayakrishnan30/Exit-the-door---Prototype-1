extends Node

@onready var lvl_1_global_pos = %lvl1_global_pos
@onready var character = %character
@onready var moves_lvl_1 = $moves_lvl1
@export var moves_left: int
@onready var lvl_1_reset = %lvl1_reset

func _ready():
	lvl_1_reset.visible = false
	moves_label()
	
func subtract_moves():
	moves_left -= 1
	moves_label()
	
	if moves_left == 0:
		character.visible = false
		for bdoors in get_tree().get_nodes_in_group("blue_door"):
			bdoors.get_node("Door_1_Collision").set_deferred("disabled", true)
		await get_tree().create_timer(0.4).timeout
		lvl_1_reset.visible = true
		

func moves_label():
	moves_lvl_1.text = "Moves Left - " + str(moves_left)

func lvl1_reset():
	moves_left = 4
	moves_label()
	lvl_1_reset.visible = false
	character.global_position = lvl_1_global_pos.global_position
	for bdoors in get_tree().get_nodes_in_group("blue_door"):
			bdoors.get_node("Door_1_Collision").set_deferred("disabled", false)
	character.visible = true
