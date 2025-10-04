extends Label


# Called when the node enters the scene tree for the first time.
func _ready():
	$".".modulate = Color.BLACK
func _input(event):
	if event is InputEventMouseButton:
		$".".modulate = Color.BLUE
	

