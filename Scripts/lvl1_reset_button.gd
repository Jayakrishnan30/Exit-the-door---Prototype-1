extends "res://Scripts/reset_button.gd"


@onready var lvl_moves = %lvl_moves

func _on_pressed():
	lvl_moves.lvl1_reset()
