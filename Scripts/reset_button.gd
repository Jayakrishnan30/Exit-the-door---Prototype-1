extends TextureButton


func _on_pressed():
	
	set_pressed(true)
	# After 0.05 seconds, return to normal sprite
	await get_tree().create_timer(0.05).timeout
	set_pressed(false)

