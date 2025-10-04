extends Area2D

signal purple_bg(bg)

@onready var purple_door_collision = $purple_door_collision
@onready var lvl_2_bg_collision = $lvl2_bg_collision

var door_open = false
var can_enter := false 
var inside = false
#
#@export var linked_door: NodePath
#var door_ref
#
#func _ready():
	#if linked_door != NodePath():
		#door_ref = get_node(linked_door)

func _input_event(viewport, event, shape_idx):
	if event.is_action_pressed("click_action"):
		await get_tree().create_timer(0.5).timeout
		#if can_enter:
		#if door_open == true:
		#if door_ref and door_ref.door_open == true:
		emit_signal("purple_bg", self)
		print("Background clicked, teleporting")
		#else:
			#print("Door is closed → cannot enter")
##

#
#func _on_area_entered(area):
	#print("area entered")
	#lvl_2_bg_collision.set_deferred("disabled", true)
#
#
#func _on_area_exited(area):
	#print("area exited")
	#lvl_2_bg_collision.set_deferred("disabled", false)


@export var target_door: NodePath  # the teleport destination door
@export var character: AnimatedSprite2D
var char_inside: bool = false

func _on_area_entered(area):
	if area.is_in_group("char"):
		char_inside = true

func _on_area_exited(area):
	if area.is_in_group("char"):
		char_inside = false
	
func _on_purple_bg(bg):
	if char_inside:
		print("Character is inside", name)
	else:
		if target_door != NodePath():
			var target_node = get_node(target_door)
			print("Teleporting from ", name, "to ", target_node.name)
			character.visible = false
			await get_tree().create_timer(0.3).timeout
			character.visible = true
			character.global_position = target_node.global_position
