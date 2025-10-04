extends Node2D

@onready var door_1_collision = $Door_1_Collision
@onready var character = $character
#region Blue Door
@onready var blue_door_1 = $Blue_Door_1
@onready var blue_door_2 = $Blue_Door_2
@onready var blue_door_3 = $Blue_Door_3
@onready var blue_door_4 = $Blue_Door_4
@onready var blue_door_5 = $Blue_Door_5
@onready var blue_door_6 = $Blue_Door_6
@onready var blue_door_7 = $Blue_Door_7
@onready var blue_door_8 = $Blue_Door_8
@onready var blue_door_9 = $Blue_Door_9
#endregion
@onready var camera_2d = $Camera2D
@onready var lvl_end_position = $Camera2D/lvl_end_position
@onready var lvl_2_position = $Camera2D/lvl2_position
@onready var lvl_2_bg = $"."
@onready var green_telept = $green_telept
@onready var lvl_2_bg2 = $lvl2_bg
@onready var lvl_2_end_position = $Camera2D/lvl2_end_position
@onready var lvl_3_position = $Camera2D/lvl3_position
@onready var green_door_main = $Green_door_Main

#region Green Door
#Green Door
@onready var green_door = $Green_door_Main/Green_door
@onready var green_door_2 = $Green_door_Main/Green_door2
@onready var green_door_3 = $Green_door_Main/Green_door3
@onready var green_door_4 = $Green_door_Main/Green_door4
@onready var green_door_5 = $Green_door_Main/Green_door5
@onready var green_door_6 = $Green_door_Main/Green_door6
@onready var green_door_7 = $Green_door_Main/Green_door7
@onready var green_door_8 = $Green_door_Main/Green_door8
@onready var green_door_9 = $Green_door_Main/Green_door9
@onready var green_door_10 = $Green_door_Main/Green_door10
@onready var green_door_11 = $Green_door_Main/Green_door11
@onready var green_door_12 = $Green_door_Main/Green_door12
@onready var green_door_13 = $Green_door_Main/Green_door13
@onready var green_door_14 = $Green_door_Main/Green_door14
@onready var green_door_15 = $Green_door_Main/Green_door15
@onready var green_door_16 = $Green_door_Main/Green_door16
@onready var green_door_17 = $Green_door_Main/Green_door17
#endregion

#region Purple BG
#Purple Door BG
@onready var lvl_3_bg_01 = $purple_bg_main/lvl3_bg01
@onready var lvl_3_bg_2 = $purple_bg_main/lvl3_bg2
@onready var lvl_3_bg_3 = $purple_bg_main/lvl3_bg3
@onready var lvl_3_bg_4 = $purple_bg_main/lvl3_bg4
@onready var lvl_3_bg_5 = $purple_bg_main/lvl3_bg5
@onready var lvl_3_bg_6 = $purple_bg_main/lvl3_bg6
@onready var lvl_3_bg_7 = $purple_bg_main/lvl3_bg7
@onready var lvl_3_bg_8 = $purple_bg_main/lvl3_bg8
@onready var lvl_3_bg_9 = $purple_bg_main/lvl3_bg9
@onready var lvl_3_bg_10 = $purple_bg_main/lvl3_bg10
@onready var lvl_3_bg_11 = $purple_bg_main/lvl3_bg11
@onready var lvl_3_bg_12 = $purple_bg_main/lvl3_bg12
@onready var lvl_3_bg_13 = $purple_bg_main/lvl3_bg13
@onready var lvl_3_bg_14 = $purple_bg_main/lvl3_bg14
@onready var lvl_3_bg_15 = $purple_bg_main/lvl3_bg15
@onready var lvl_3_bg_16 = $purple_bg_main/lvl3_bg16
@onready var lvl_3_bg_17 = $purple_bg_main/lvl3_bg17
@onready var lvl_3_bg_18 = $purple_bg_main/lvl3_bg18
@onready var lvl_3_bg_19 = $purple_bg_main/lvl3_bg19
@onready var lvl_3_bg_20 = $purple_bg_main/lvl3_bg20
@onready var lvl_3_bg_21 = $purple_bg_main/lvl3_bg21
@onready var lvl_3_bg_22 = $purple_bg_main/lvl3_bg22
#endregion

#Purple Door
@onready var purple_door = $Purple_door_main/purple_door


func _ready():
#region Blue Door Connection
	blue_door_1.connect("door_entered", Callable(self, "_on_blue_door_1_door_entered"))
	blue_door_2.connect("door_entered", Callable(self, "_on_blue_door_1_door_entered"))
	blue_door_3.connect("door_entered", Callable(self, "_on_blue_door_1_door_entered"))
	blue_door_4.connect("door_entered", Callable(self, "_on_blue_door_1_door_entered"))
	blue_door_5.connect("door_entered", Callable(self, "_on_blue_door_1_door_entered"))
	blue_door_6.connect("door_entered", Callable(self, "_on_blue_door_1_door_entered"))
	blue_door_7.connect("door_entered", Callable(self, "_on_blue_door_1_door_entered"))
	blue_door_8.connect("door_entered", Callable(self, "_on_blue_door_1_door_entered"))
#endregion
	#green_door.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	
#region Green Door Connection
	green_door_2.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_3.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_4.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_5.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_6.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_7.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_8.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_9.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_10.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_11.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_12.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_13.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_14.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_15.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	green_door_16.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
#endregion
	
#region Purple Door Connection
	#Purple Door BG
	lvl_3_bg_01.connect("purple_bg", Callable(self, "_on_lvl_3_bg_01_purple_bg"))
	lvl_3_bg_2.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_3.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_4.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_5.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_6.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_7.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_8.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_9.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_10.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_11.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_12.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_13.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_14.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_15.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_16.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_17.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_18.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_19.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_20.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
	lvl_3_bg_21.connect("purple_bg", Callable(self, "_on_lvl_3_bg_purple_bg"))
#endregion
	
	#purple_door.door_purple_opened.connect(_on_purple_door_door_purple_opened)
	#lvl_3_bgn.purple_bg.connect(_on_lvl_3_bg_purple_bg)
	#green_door_16.connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	#purple_door._on_purple_door_door_purple_opened.connect(door_purple_opened)
	#$PurpleBackground.purple_bg.connect(_on_bg_clicked)
	#purple_door.connect("door_purple_opened", Callable(self, "_on_purple_door_door_purple_opened"))
	#get_node("Green_door_Main/Green_door/Bg_area_lvl2").connect("door_green_entered", Callable(self, "_on_green_door_door_green_entered"))
	#for door in get_tree().get_nodes_in_group("doors"):
		#door.connect("door_green_opened", Callable(self, "_on_green_door_door_green_opened"))

#func _on_door_opened(door):
	# Just feedback if needed
	#print(door.name, "opened!")
		
func _on_blue_door_1_door_entered(door):
	#var character_position = $Blue_Door_6/teleport_pt.global_position
	# Door 1 - Door 6
	if door == blue_door_1:
		# Door Open and Close Animation Plays and the state of door
		$Blue_Door_6/door_1.play("Blue Door Open")
		blue_door_6.door_open = true
		#$Blue_Door_1/door_1.play("Blue Door Close")
		#blue_door_1.door_open = false
		#character.visible = false
		await get_tree().create_timer(0.3).timeout
		# Teleport Character to door 6
		character.global_position = $Blue_Door_6/bg_area/teleport_pt.global_position
		# Door 2 - Door 8
	elif door == blue_door_2:
		# Door Open and Close Animation Plays and the state of door
		$Blue_Door_8/door_1.play("Blue Door Open")
		blue_door_8.door_open = true
		#$Blue_Door_2/door_1.play("Blue Door Close")
		#blue_door_2.door_open = false
		await get_tree().create_timer(0.3).timeout
		# Teleport Character to door 8
		character.global_position = $Blue_Door_8/bg_area/teleport_pt.global_position
		
	# Door 3 - Door 9
	elif door == blue_door_3:
		# Door Open and Close Animation Plays and the state of door
		$Blue_Door_9/door_1.play("Blue Door Open")
		blue_door_9.door_open = true
		#$Blue_Door_3/door_1.play("Blue Door Close")
		#blue_door_3.door_open = false
		camera_2d.global_position = lvl_end_position.global_position
		await get_tree().create_timer(0.3).timeout
		# Teleport Character to door 9
		character.global_position = $Blue_Door_9/bg_area/teleport_pt.global_position
		
		# Door 4 - Door 2
	elif door == blue_door_4:
		# Door Open and Close Animation Plays and the state of door
		$Blue_Door_2/door_1.play("Blue Door Open")
		blue_door_2.door_open = true
		#$Blue_Door_4/door_1.play("Blue Door Close")
		#blue_door_4.door_open = false
		await get_tree().create_timer(0.3).timeout
		# Teleport Character to door 2
		character.global_position = $Blue_Door_2/bg_area/teleport_pt.global_position
		
		# Door 5 - Door 1
	elif door == blue_door_5:
		# Door Open and Close Animation Plays and the state of door
		$Blue_Door_1/door_1.play("Blue Door Open")
		blue_door_1.door_open = true
		#$Blue_Door_5/door_1.play("Blue Door Close")
		#blue_door_5.door_open = false
		await get_tree().create_timer(0.3).timeout
		# Teleport Character to door 1
		character.global_position = $Blue_Door_1/bg_area/teleport_pt.global_position
		
		# Door 6 - Door 3
	elif door == blue_door_6:
		# Door Open and Close Animation Plays and the state of door
		$Blue_Door_3/door_1.play("Blue Door Open")
		blue_door_3.door_open = true
		#$Blue_Door_6/door_1.play("Blue Door Close")
		#blue_door_6.door_open = false
		await get_tree().create_timer(0.3).timeout
		# Teleport Character to door 3
		character.global_position = $Blue_Door_3/bg_area/teleport_pt.global_position
		
		# Door 7 - Door 4
	elif door == blue_door_7:
		# Door Open and Close Animation Plays and the state of door
		$Blue_Door_4/door_1.play("Blue Door Open")
		blue_door_4.door_open = true
		#$Blue_Door_7/door_1.play("Blue Door Close")
		#blue_door_7.door_open = false
		await get_tree().create_timer(0.3).timeout
		# Teleport Character to door 4
		character.global_position = $Blue_Door_4/bg_area/teleport_pt.global_position
		
		# Door 8 - Door 5
	elif door == blue_door_8:
		# Door Open and Close Animation Plays and the state of door
		$Blue_Door_5/door_1.play("Blue Door Open")
		blue_door_5.door_open = true
		#$Blue_Door_8/door_1.play("Blue Door Close")
		#blue_door_8.door_open = false
		await get_tree().create_timer(0.3).timeout
		# Teleport Character to door 5
		character.global_position = $Blue_Door_5/bg_area/teleport_pt.global_position

#func _on_green_door_door_green_opened(door: Node):
	#$Green_door_Main/Green_door13/green_door_anim.play("Green_door_open")
	#green_door_13.door_open = true
	# 1. Open all doors
	#for gdoors in get_tree().get_nodes_in_group("green_doors"):
		#gdoors.open()
	#
	#await get_tree().create_timer(1.0).timeout
#
	# 2. Teleport character to the clicked door's Marker2D
	##var teleport_point = clicked_door.get_node("Marker2D")
	##character.global_position = teleport_point.global_position
#
	# 3. Close all doors (after teleport)
	#for gdoors in get_tree().get_nodes_in_group("green_doors"):
		#gdoors.close()
###
	##if door == green_door_2:
		##_on_door_clicked($Green_door_Main/Green_door2)

#Level-2, Green Door
func _on_green_door_door_green_entered(door):
	if door == green_door:
		# Door Open and Close Animation Plays and the state of door
		$Green_door_Main/Green_door/green_door_anim.play("Green_door_close")
		green_door.door_open = false
		await get_tree().create_timer(0.8).timeout
		camera_2d.global_position = lvl_2_position.global_position
		await get_tree().create_timer(0.3).timeout
		# Teleport Character to door 6
		character.global_position = $char_lvl2_pos.global_position
	
	elif door == green_door_2:
		#3. Close all doors (after teleport)
		#for gdoors in get_tree().get_nodes_in_group("green_doors"):
			#gdoors.close()
		#gdoors.close()
		#_on_door_clicked($Green_door_Main/Green_door2)
		# Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door9/green_door_anim.play("Green_door_open")
		#green_door_9.door_open = true
		#all_door_open()
		#$Blue_Door_5/door_1.play("Blue Door Open")
		#green_door_2.door_open = true
		#$Blue_Door_8/door_1.play("Blue Door Close")
		#blue_door_8.door_open = false
		await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 9
		character.global_position = $Green_door_Main/Green_door9/Bg_area_lvl2/Marker2D.global_position
	
	elif door == green_door_3:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door13/green_door_anim.play("Green_door_open")
		#green_door_13.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 13
		character.global_position = $Green_door_Main/Green_door13/Bg_area_lvl2/Marker2D.global_position
	
	elif door == green_door_4:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door11/green_door_anim.play("Green_door_open")
		#green_door_11.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 11
		character.global_position = $Green_door_Main/Green_door11/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_5:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door16/green_door_anim.play("Green_door_open")
		#green_door_16.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 16
		character.global_position = $Green_door_Main/Green_door16/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_6:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door14/green_door_anim.play("Green_door_open")
		#green_door_14.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 14
		character.global_position = $Green_door_Main/Green_door14/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_7:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door4/green_door_anim.play("Green_door_open")
		#green_door_4.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 4
		character.global_position = $Green_door_Main/Green_door4/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_8:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door15/green_door_anim.play("Green_door_open")
		#green_door_15.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 15
		character.global_position = $Green_door_Main/Green_door15/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_9:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door13/green_door_anim.play("Green_door_open")
		#green_door_13.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 13
		character.global_position = $Green_door_Main/Green_door13/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_10:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door7/green_door_anim.play("Green_door_open")
		#green_door_7.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 7
		character.global_position = $Green_door_Main/Green_door7/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_11:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door3/green_door_anim.play("Green_door_open")
		#green_door_3.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 3
		character.global_position = $Green_door_Main/Green_door3/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_12:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door9/green_door_anim.play("Green_door_open")
		#green_door_9.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 9
		character.global_position = $Green_door_Main/Green_door9/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_13:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door2/green_door_anim.play("Green_door_open")
		#green_door_2.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 2
		character.global_position = $Green_door_Main/Green_door2/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_14:
		## Door Open and Close Animation Plays and the state of door
		$Green_door_Main/Green_door17/green_door_anim.play("Green_door_open")
		green_door_17.door_open = true
		camera_2d.global_position = lvl_end_position.global_position
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 17
		character.global_position = $Green_door_Main/Green_door17/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_15:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door6/green_door_anim.play("Green_door_open")
		#green_door_6.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 6
		character.global_position = $Green_door_Main/Green_door6/Bg_area_lvl2/Marker2D.global_position
		
	elif door == green_door_16:
		## Door Open and Close Animation Plays and the state of door
		#$Green_door_Main/Green_door12/green_door_anim.play("Green_door_open")
		#green_door_12.door_open = true
		#await get_tree().create_timer(0.3).timeout
		# Teleport Character to Green Door 12
		character.global_position = $Green_door_Main/Green_door12/Bg_area_lvl2/Marker2D.global_position	

#
#func _on_purple_door_door_purple_opened(door):
	#print("door_opened")
	#lvl_3_bgn.can_enter = true  # allow background clicking only when door is open
	#print("Background is now clickable")
	#if door == $Purple_door_main/purple_door:
		##lvl_3_bg_coll.disabled = false
		#purple_door_coll.disabled = true

	# When door opens → enable background entry
	#$lvl3_bgackground.can_enter = true
	#print("Background is now enterable")
#var char_inisde = false
##
#func _on_lvl_3_bg_13_area_entered(area):
	#if area.is_in_group("char"):
		#char_inisde = true
		#print("Character entered door area")
#
#func _on_lvl_3_bg_13_area_exited(area):
	#if area.is_in_group("char"):
		#char_inisde = false
		#print("Character exited door area")

func _on_lvl_3_bg_01_purple_bg(bg):
	if bg == lvl_3_bg_01:
		character.global_position = $char_lvl3_pos.global_position	
		camera_2d.global_position = $Camera2D/lvl3_position.global_position
		print("Teleported to level 3")
		

func _on_lvl_3_bg_22_area_entered(area):
	camera_2d.global_position = $Camera2D/lvl3_end_position.global_position

#func _on_lvl_3_bg_13_purple_bg(bg):		
	#if bg == lvl_3_bg_13:
		#if char_inisde:
			#print("character is inside")
		#else:	
		 ##Teleport Character to Purple Door Exit (22)
			#character.global_position = $purple_bg_main/lvl3_bg22.global_position	
			#camera_2d.global_position = $Camera2D/lvl3_end_position.global_position	
	#elif bg == lvl_3_bg_2:
			## Teleport Character to Purple Door 14
		#character.global_position = $purple_bg_main/lvl3_bg14.global_position	
	#elif bg == lvl_3_bg_3:
		## Teleport Character to Purple Door 13
		#character.global_position = $purple_bg_main/lvl3_bg13.global_position	
	#elif bg == lvl_3_bg_4:
		## Teleport Character to Purple Door 18
		#character.global_position = $purple_bg_main/lvl3_bg18.global_position	
	#elif bg == lvl_3_bg_5:
		## Teleport Character to Purple Door 11
		#character.global_position = $purple_bg_main/lvl3_bg11.global_position	
	#elif bg == lvl_3_bg_6:
		## Teleport Character to Purple Door 9
		#character.global_position = $purple_bg_main/lvl3_bg9.global_position	
	#elif bg == lvl_3_bg_7:
		## Teleport Character to Purple Door 12
		#character.global_position = $purple_bg_main/lvl3_bg12.global_position	
	#elif bg == lvl_3_bg_8:
		## Teleport Character to Purple Door 13
		#character.global_position = $purple_bg_main/lvl3_bg13.global_position	
	#elif bg == lvl_3_bg_9:
		## Teleport Character to Purple Door 21
		#character.global_position = $purple_bg_main/lvl3_bg21.global_position	
	#elif bg == lvl_3_bg_10:
		## Teleport Character to Purple Door 12
		#character.global_position = $purple_bg_main/lvl3_bg12.global_position	
	#elif bg == lvl_3_bg_11:
		## Teleport Character to Purple Door 5
		#character.global_position = $purple_bg_main/lvl3_bg5.global_position	
	#elif bg == lvl_3_bg_12:
		## Teleport Character to Purple Door 7
		#character.global_position = $purple_bg_main/lvl3_bg7.global_position	
	
	#elif bg == lvl_3_bg_14:
		## Teleport Character to Purple Door 3
		#character.global_position = $purple_bg_main/lvl3_bg3.global_position	
	#elif bg == lvl_3_bg_15:
		## Teleport Character to Purple Door 8
		#character.global_position = $purple_bg_main/lvl3_bg8.global_position	
	#elif bg == lvl_3_bg_16:
		## Teleport Character to Purple Door 3
		#character.global_position = $purple_bg_main/lvl3_bg3.global_position	
	#elif bg == lvl_3_bg_17:
		## Teleport Character to Purple Door 21
		#character.global_position = $purple_bg_main/lvl3_bg21.global_position	
	#elif bg == lvl_3_bg_18:
		## Teleport Character to Purple Door 6
		#character.global_position = $purple_bg_main/lvl3_bg6.global_position		
	#elif bg == lvl_3_bg_19:
		## Teleport Character to Purple Door 20
		#character.global_position = $purple_bg_main/lvl3_bg20.global_position	
	#elif bg == lvl_3_bg_20:
		## Teleport Character to Purple Door 4
		#character.global_position = $purple_bg_main/lvl3_bg4.global_position	
	##elif bg == lvl_3_bg_21:
		## Teleport Character to Purple Door 2
		##character.global_position = $purple_bg_main/lvl3_bg2.global_position
		##if not char_inisde:
			#print("char is inside")
			#char_inisde = true
		##else:
			#print("char is not inside")
			# Teleport Character to Purple Door 2
			#character.global_position = $purple_bg_main/lvl3_bg2.global_position	
			#char_inisde = false												
#
#func _on_lvl_3_bg_21_area_entered(area):
	#if area.is_in_group("char"):
		#char_inisde = true
		#print("Character entered door area")
#
#
#func _on_lvl_3_bg_21_area_exited(area):
	#if area.is_in_group("char"):
		#char_inisde = false
		#print("Character exited door area")
#
#func _on_lvl_3_bg_21_purple_bg(bg):
	#if bg == lvl_3_bg_21:
	##var char_inisde = false
		#if char_inisde:
			#print("char is inside")
			##print("char is inside")
			##char_inisde = true
		#else:
			#print("Teleporting character...")
			#character.global_position = $purple_bg_main/lvl3_bg2.global_position
		## Teleport Character to Purple Door 2
					#
		##char_inisde = false


