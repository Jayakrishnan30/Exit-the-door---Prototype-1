extends Area2D


#Door opened and entered signals
signal door_green_opened(door)
signal door_green_entered(door)

#Door Animation & Collision
@onready var green_door_anim = $green_door_anim
@onready var green_door_collision = $green_door_collision
@onready var lvl_2_bg = $lvl2_bg
@onready var lvl_2_bg_collision = $lvl2_bg_collision
@onready var green_telept = $green_telept


#@onready var bg_area = $bg_area
#@onready var blue_door_1 = $"."
#@onready var door_1 = $door_1
#@onready var character = $"."
#@onready var teleport_pt = $teleport_pt
var door_open = false
var char_inside := false     # tracks whether the character is currently inside this door area
#var door_locked = false


func _input_event(viewport, event, shape_idx):
	if event.is_action_pressed("click_action"):
		if not door_open:
			green_door_anim.play("Green_door_open")
			door_open = true
			emit_signal("door_green_opened", self)
			print("door_clicked")
			#if door_open == true:
				#await get_tree().create_timer(1.0).timeout
				#for gdoors in get_tree().get_nodes_in_group("green_doors"):
					#gdoors.close()
				#door_open = false
				#green_door_anim.play("Green_door_close")
				#door_open = false		
			#else:	
				#return
		else:
			# Door is already open — treat as "enter"
			emit_signal("door_green_entered", self)
		
#func _char_not_in_door():
	#if door_open == true and character.global_position not in teleport_pt.global_position:
		#await get_tree().create_timer(1.0).timeout
		#door_1.play("Blue Door Close")
		#door_open = false		
#func _ready():
	#$Door_1_Collision.disabled = door_locked
#
#
#func _on_bg_area_lvl_2_door_green_entered(background):
	#emit_signal("door_green_entered", self)


func open():
	#$green_door_collision.set_deferred("disabled", true)
	green_door_anim.play("Green_door_open")
	door_open = true

func close():
	#$green_door_collision.set_deferred("disabled", false)
	green_door_anim.play("Green_door_close")
	door_open = false

func _on_door_green_opened(door):
	#$green_door_collision.set_deferred("disabled", true)
	for gdoors in get_tree().get_nodes_in_group("green_doors"):
		gdoors.open()



func _on_door_green_entered(door):
	for gdoors in get_tree().get_nodes_in_group("green_doors"):
		gdoors.close()

##
#func _on_area_entered(area):
	#for gdoors in get_tree().get_nodes_in_group("green_doors"):
		#gdoors.close()
##
#func _on_area_entered(area):
	#for gdoors in get_tree().get_nodes_in_group("green_doors"):
		#gdoors.close()

##
#func _on_area_exited(area):
		#green_door_anim.play("Green_door_close")
		#door_open = false
##
#func _on_bg_area_lvl_2_area_entered(area):
	## only react to the player Area2D
	#if not area.is_in_group("char"):
		#return
#
	## If the door is OPEN and the character just entered, disable click collision
	#if door_open == true and not char_inside:
		#char_inside = true
		#$green_door_collision.set_deferred("disabled", true)
		#print("Character entered open door → click disabled")
#
	## If door is closed, do nothing (keep click enabled)
	#else:
		#print("Entered but door is closed; click remains enabled")

#func _on_bg_area_lvl_2_area_exited(area):
	## only react to the player Area2D
	#if not area.is_in_group("char"):
		#return
#
	## Only re-enable if we previously marked the character as inside
	#if char_inside:
		#char_inside = false
		#$green_door_collision.set_deferred("disabled", false)
		#print("Character left door area → click enabled again")
#
#func _on_bg_area_lvl_2_area_entered(area):
	##if door_open == true and not area.is_in_group("char"):
		#$green_door_collision.set_deferred("disabled", true)
		##door_open = true
	##else:
		##return


func _on_bg_area_lvl_2_area_entered(area):
	$green_door_collision.set_deferred("disabled", true)


func _on_bg_area_lvl_2_area_exited(area):
	$green_door_collision.set_deferred("disabled", false)


##
#func _on_door_green_entered(door):
	#$green_door_collision.set_deferred("disabled", true)
	##if $Bg_area_lvl2.is_in_group("char"):
		#
#


