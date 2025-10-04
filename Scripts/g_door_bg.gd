extends Area2D


var door_open = false
var can_enter := false 
#
#@export var linked_door: NodePath
#var door_ref
#
#func _ready():
	#if linked_door != NodePath():
		#door_ref = get_node(linked_door)

func _input_event(viewport, event, shape_idx):
	if event.is_action_pressed("click_action"):
		#if can_enter:
		#if door_open == true:
		#if door_ref and door_ref.door_open == true:
			emit_signal("g_doorbg", self)
			print("Background clicked, teleporting")
		#else:
			#print("Door is closed → cannot enter")
#
