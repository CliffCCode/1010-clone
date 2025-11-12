extends Node2D

var grid: Array
const BOARDSIZE: int = 10
const SCALE: int = 2 #used to offset tile art scaling

@onready var pieces_map = $PiecesMap
@onready var preview_map = $PreviewMap
@onready var shape_lib = $shape_lib

var zone = {
	"R" : Vector2i(9,3),
	"C" : Vector2i(2,5),
	"I" : Vector2i(17,3),
}
var zone_pick: int
var next_shape: Array

func _ready():
	for y in range(BOARDSIZE):
		var row = []
		for x in range(BOARDSIZE):
			var tile: bool = false
			row.append(tile)
		grid.append_array(row)
	
	next_shape = shape_lib.shapeSelect()

func _process(delta):
	preview_map.clear()
	# hover mouse
	var mouse = get_local_mouse_position()
	mouse /= SCALE
	var previewPos = preview_map.local_to_map(mouse)
	
	
	for unit in next_shape:
		var offset = Vector2i(unit)
		var preview = previewPos + offset
		highlight(preview)


func _input(event):
	# Mouse in viewport coordinates.
	if event is InputEventMouseButton:
		var eventOrigin = Vector2i(event.position.round())
		eventOrigin /= SCALE
		var mapPos = pieces_map.local_to_map(eventOrigin)
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			zone_picker()
			var shape = next_shape
			next_shape = shape_lib.shapeSelect()
			preview_map.clear()
			for unit in shape:
				var offset = Vector2i(unit)
				var unit_pos = mapPos + offset
				add_pieces(unit_pos)
				
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			pieces_map.erase_cell(mapPos)
			pieces_map.clear()

func add_pieces(pos:Vector2i):
	var options = zone.values()
	pieces_map.set_cell(pos, 0, options[zone_pick])
	

func zone_picker():
	zone_pick = randi_range(0,zone.size()-1)
	pass

func grid_convert(map:Array):
	var grid = []
	for y in grid:
		for x in grid[y]:
			if grid[y][x]:  # or some condition
				var pos = Vector2i(x, y)
				grid.append(pos)
	print(grid)
	return grid

func highlight(pos:Vector2i):
	preview_map.set_cell(pos, 0, Vector2i(14,9))
