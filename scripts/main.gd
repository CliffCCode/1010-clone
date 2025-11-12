extends Node2D

var grid: Array
const BOARDSIZE: int = 8

@onready var pieces_map = $PiecesMap
@onready var preview_map = $PreviewMap
@onready var shape_lib = $shape_lib

var zone = {
	"R" : Vector2i(9,3),
	"C" : Vector2i(2,5),
	"I" : Vector2i(17,3),
}
var zone_pick: int

func _ready():
	for y in range(BOARDSIZE):
		var row = []
		for x in range(BOARDSIZE):
			var tile: bool = false
			row.append(tile)
		grid.append_array(row)


func _process(delta):
	pass


func _input(event):
	# Mouse in viewport coordinates.
	if event is InputEventMouseButton:
		var eventOrigin = Vector2i(event.position.round())
		var mapPos = pieces_map.local_to_map(eventOrigin)
		mapPos /=2
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			zone_picker()
			var shape = shape_lib.shapeSelect()
			for unit in shape:
				var offset = Vector2i(unit)
				var unit_pos = mapPos + offset
				add_pieces(unit_pos)
				
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			pieces_map.erase_cell(mapPos)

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
