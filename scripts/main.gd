extends Node

var grid: Array
var mouse_pos: Vector2i
const BOARDSIZE: int = 10
const SCALE: int = 2 #used to offset tile art scaling

@onready var board = $board
@onready var board_map = $board/BoardMap
@onready var pieces_map = $board/PiecesMap
@onready var preview_map = $board/PreviewMap
@onready var shape_lib = $shape_lib


var zone = {
	"R" : Vector2i(9,3),
	"C" : Vector2i(2,5),
	"I" : Vector2i(17,3),
}

var zone_pick: int
var next_shape: Array

func _ready():
	# Create game grid
	for y in range(BOARDSIZE):
		var row = []
		for x in range(BOARDSIZE):
			var tile: bool = false
			row.append(tile)
		grid.append(row)
	
	next_shape = shape_lib.shapeSelect()

func _process(delta):
	preview_map.clear()
	get_mouse()
	
	for unit in next_shape:
		var offset = Vector2i(unit)
		var preview = mouse_pos + offset
		highlight(preview)


func _input(event):
	# Mouse in viewport coordinates.
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			preview_map.clear()
			add_shape()
			check_full()
			

func add_shape():
	zone_picker()
	var options = zone.values()
	var shape = next_shape
	for unit in shape:
		var offset = Vector2i(unit)
		var unit_pos = mouse_pos + offset
		if unit_pos.x < BOARDSIZE and unit_pos.y < BOARDSIZE: # placeholder, to implement real add checker
			grid[unit_pos.y][unit_pos.x] = true
			pieces_map.set_cell(unit_pos, 0, options[zone_pick])
	next_shape = shape_lib.shapeSelect()
	

func zone_picker():
	zone_pick = randi_range(0,zone.size()-1)
	pass

func highlight(pos:Vector2i):
	preview_map.set_cell(pos, 0, Vector2i(14,9))

func get_mouse():
	mouse_pos = board.get_local_mouse_position()
	mouse_pos /= SCALE
	mouse_pos = preview_map.local_to_map(mouse_pos)
	
	# Clamp to grid bounds
	mouse_pos.x = clampi(mouse_pos.x, 0, 9)
	mouse_pos.y = clampi(mouse_pos.y, 0, 9)

func check_full():
	for y in range(grid.size()):
		var row = grid[y]
		if row.count(true) == row.size():
			clear_row(y)
	
	for x in BOARDSIZE:
		var count = 0
		for y in BOARDSIZE:
			if grid[y][x]:
				count += 1
		if count == BOARDSIZE:
			clear_column(x)

func clear_row(row:int):
	for i in BOARDSIZE:
		pieces_map.erase_cell(Vector2i(i,row))
		grid[row][i] = false

func clear_column(col:int):
	for i in BOARDSIZE:
		pieces_map.erase_cell(Vector2i(col,i))
		grid[i][col] = false
