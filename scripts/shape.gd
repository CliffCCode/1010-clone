extends Node2D

class_name TShape

@export_multiline var cells: String
@export var color: Color
@export var weight = 1.0
@export var tile_texture: Texture

var tile_map: Array = []
var tsize: int
var step_size: int = 16
var edge_pos
var coordinate_matrices = [[-1,1], [-1,0,1],[-2,-1,1,2]]
var tile


func _ready():
	# Cells to cordinates
	var lines = cells.split("\n")
	for y in range(lines.size()):
		var line = lines[y]
		for x in range(line.length()):
			var ch = lines[y][x]
			if ch == "x":
				tile_map.append(Vector2i(x,y))
	# print(tile_map)
	# tsize = int(max(tile_map.size(), tile_map[0].size()))
