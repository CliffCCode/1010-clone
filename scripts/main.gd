extends Node

var grid: Array
var mouse_pos: Vector2i
const BOARDSIZE: int = 10
const SCALE: int = 2 #used to offset tile art scaling
var high_light: Color

var zone = {
	"R" : Vector2i(9,3),
	"C" : Vector2i(2,5),
	"I" : Vector2i(17,3),
}
var zone_pick: int
var next_shape: Array

@onready var board = $Board
@onready var board_map = $Board/BoardMap
@onready var pieces_map = $Board/PiecesMap
@onready var preview_map = $Board/PreviewMap
@onready var shape_lib = $shape_lib

signal lines_cleared(lines)
signal shape_placed(tiles)

func _ready():
	high_light = Color("#FFFF0055")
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
			
	if event.is_action_pressed('ui_select'):
		print("space")

func add_shape():
	if place_checker() == false:
		high_light = Color("#FF000055")
		await get_tree().create_timer(0.2).timeout
		high_light = Color("#FFFF0055")
		return
	zone_picker()
	var options = zone.values()
	var shape = next_shape
	for unit in shape:
		var offset = Vector2i(unit)
		var unit_pos = mouse_pos + offset
		grid[unit_pos.y][unit_pos.x] = true
		pieces_map.set_cell(unit_pos, 0, options[zone_pick])
	emit_signal("shape_placed", shape.size())
	next_shape = shape_lib.shapeSelect()
	

func zone_picker():
	zone_pick = randi_range(0,zone.size()-1)
	pass

func highlight(pos:Vector2i):
	preview_map.set_cell(pos, 0, Vector2i(14,9))
	preview_map.set_modulate(high_light)

func get_mouse():
	mouse_pos = board.get_local_mouse_position()
	mouse_pos /= SCALE
	mouse_pos = preview_map.local_to_map(mouse_pos)
	
	# Clamp to grid bounds
	mouse_pos.x = clampi(mouse_pos.x, 0, 9)
	mouse_pos.y = clampi(mouse_pos.y, 0, 9)

func check_full():
	var line_count: int = 0
	for y in range(grid.size()):
		var row = grid[y]
		if row.count(true) == row.size():
			clear_row(y)
			line_count += 1
	
	for x in BOARDSIZE:
		var count = 0
		for y in BOARDSIZE:
			if grid[y][x]:
				count += 1
		if count == BOARDSIZE:
			clear_column(x)
			line_count += 1
	
	if line_count >= 1:
		emit_signal("lines_cleared", line_count)

func clear_row(row:int):
	for i in BOARDSIZE:
		clear_cell(Vector2i(i,row))
		grid[row][i] = false

func clear_column(col:int):
	for i in BOARDSIZE:
		clear_cell(Vector2i(col,i))
		grid[i][col] = false

func clear_cell(pos: Vector2i):
	pieces_map.set_cell(pos, 0, Vector2i(27,5))
	await get_tree().create_timer(0.1).timeout
	pieces_map.erase_cell(pos)

func place_checker() -> bool:
	for unit in next_shape:
		var offset = Vector2i(unit)
		var unit_pos = mouse_pos + offset
		if unit_pos.x < 0 or unit_pos.x>=BOARDSIZE or unit_pos.y < 0 or unit_pos.y>=BOARDSIZE:
			return false
		if grid[unit_pos.y][unit_pos.x]:
			return false
	return true
