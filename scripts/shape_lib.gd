extends Node2D

var selection: int = 0
var shapes: Array

# Called when the node enters the scene tree for the first time.
func _ready():
	shapes = get_children()
	pass # Replace with function body.


func shapeSelect() -> Array:
	#returns an array of coordinates
	var chosen = shapes[selection]
	
	selection += 1
	if selection >= shapes.size():
		selection = 0
	
	return chosen.tile_map
	pass
