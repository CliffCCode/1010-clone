extends Node

@onready var label = $Label

signal score_update(new_score)

var score: int = 0
var high_score: int = 0

var score_table = {
	"1" = 40,
	"2" = 100,
	"3" = 300,
	"4" = 1200,
	"5" = 4800,
	"6" = 15000,
}

func add_score(points: int):
	score += points
	emit_signal("score_update", score)


func _on_button_pressed():
	add_score(3)


func _on_main_lines_cleared(lines):
	var points = score_table[str(lines)]
	add_score(points)


func _on_main_shape_placed(tiles):
	add_score(tiles)
