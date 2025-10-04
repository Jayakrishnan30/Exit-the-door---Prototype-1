extends Area2D

#Door opened and entered signals
signal door_opened(door)
signal door_entered(door)

@onready var lvl_moves = %lvl_moves

#Door Animation & Collision
@onready var bg_area_collision = $bg_area/bg_area_collision
@onready var door_1_collision = $Door_1_Collision
@onready var bg_area = $bg_area
@onready var blue_door_1 = $"."
@onready var door_1 = $door_1
@onready var character = $"."
@onready var teleport_pt = $teleport_pt
var door_open = false
var door_locked = false

func _input_event(viewport, event, shape_idx):
	if event.is_action_pressed("click_action"):
		if not door_open:
			door_1.play("Blue Door Open")
			door_open = true
			emit_signal("door_opened", self)
			print("door_clicked")
			if door_open == true:
				await get_tree().create_timer(1.0).timeout
				door_1.play("Blue Door Close")
				door_open = false		
		else:
			# Door is already open — treat as "enter"
			emit_signal("door_entered", self)
			lvl_moves.subtract_moves()
			#if current_moves == 0:
				#for bdoors in get_tree().get_nodes_in_group("blue_door"):
					#bg_area_collision.set_deferred("disabled", true)
					#door_1_collision.set_deferred("disabled", true)
		#
#func _char_not_in_door():
	#if door_open == true and character.global_position not in teleport_pt.global_position:
		#await get_tree().create_timer(1.0).timeout
		#door_1.play("Blue Door Close")
		#door_open = false		
#func _ready():
	#$Door_1_Collision.disabled = door_locked
#
#func _on_area_entered(area):
	#lvl1_moves -= 1 
	#var current_moves = lvl1_moves
	#lvl_moves.subtract_moves()
	#if current_moves == 0:
		#door_1_collision.set_deferred("disabled", true)
		#
func _on_area_exited(area):
		door_1.play("Blue Door Close")
		door_open = false


#func _on_door_opened(door):
	#if door_open == true and not door.is_in_group("char"):
		#await get_tree().create_timer(1.0).timeout
		#door_1.play("Blue Door Close")
		#door_open = false
	#
	#print("collision disabled")
	#$Door_1_Collision.set_deferred("disabled", false)
	
	#if not area.is_in_group("char"):
	#if door_open == true:
		#await get_tree().create_timer(2.0).timeout
		#door_1.play("Blue Door Close")
		#door_open = false
#
#func _on_area_entered(area):
	#if area.is_in_group("char"):
		#door_locked = true
		#$Door_1_Collision.set_deferred("disabled", true)
		#print("Door collision disabled")
#
#func _on_area_exited(area):
	#if area.is_in_group("char"):
		#if door_locked:
			#print("Door locked flag still true — not re-enabling collision")
		#else:
			#$Door_1_Collision.set_deferred("disabled", false)
			#print("Door collision enabled again")
			#
#func unlock_door():
	#door_locked = false
	#$Door_1_Collision.set_deferred("disabled", true)
	#print("Door manually unlocked and collision disabled")

	
	
	#else:
		#$Door_1_Collision.set_deferred("disabled", false)
		#door_1.play("Blue Door Close")
		#door_open = false
		#print("collision disabled")
		

	#if area.is_in_group("char"):
		#$Door_1_Collision.set_deferred("disabled", false)
		#print("collision disabled")
		
	#if door_locked:
		#door_1.play("Blue Door Close")
		#door_open = false
	#if not area.is_in_group("char") and door_locked:
			#$Door_1_Collision.set_deferred("disabled", false)
			#door_1.play("Blue Door Close")
			#door_open = false
			#print("collision disabled")
	
#
#func collision_detect():
	#if bg_area.is_in_group("char"):
		#$Door_1_Collision.set_deferred("disabled", true)
		#print("collision enabled")
	#else:
		#print("collision disabled")
		#$Door_1_Collision.set_deferred("disabled", false)
	##
#
#func _on_door_entered(door):
	#if character.global_position == teleport_pt.global_position:
		#$Door_1_Collision.set_deferred("disabled", true)
		#print("collision enabled")
	#else:
		#print("collision disabled")
		#$Door_1_Collision.set_deferred("disabled", false)

