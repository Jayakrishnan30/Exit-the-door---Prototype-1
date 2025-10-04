extends Area2D

signal door_purple_opened(door)

@onready var purple_door_anim = $purple_door_anim
@onready var purple_door_collision = $purple_door_collision
@onready var lvl_2_bg_collision = $lvl3_bg/lvl2_bg_collision
@onready var lvl_3_bg = $lvl3_bg


var door_open = false

func _input_event(viewport, event, shape_idx):
	if event.is_action_pressed("click_action"):
		if not door_open:
			purple_door_anim.play("purple_door_open")
			door_open = true
			#purple_door_collision.set_deferred("disabled", true)
			#lvl_2_bg_collision.set_deferred("disabled", false)
			emit_signal("door_purple_opened", self)
			print("door_clicked")
			#bg.can_enter = true
			if door_open == true:
				await get_tree().create_timer(0.7).timeout
				purple_door_anim.play("purple_door_close")
				##for gdoors in get_tree().get_nodes_in_group("green_doors"):
					##gdoors.close()
				door_open = false
				#$purple_door_collision.set_deferred("disabled", false)
				#$lvl2_bg_collision.set_deferred("disabled", true)
				#green_door_anim.play("Green_door_close")
				#door_open = false		
		#else:
			##
			##$purple_door_collision.set_deferred("disabled", false)
			##$lvl2_bg_collision.set_deferred("disabled", true)
			 ###Door is already open — treat as "enter"
			#emit_signal("purple_bg", self)


func _on_area_entered(area):
	purple_door_anim.play("purple_door_open")
	door_open = true


func _on_area_exited(area):
	purple_door_anim.play("purple_door_close")
	door_open = false
