extends Node

@onready var label = $Label

var score: int = 0
var high_score: int = 0

var score_table = {
	"1" = 10,
	"2" = 30,
	"3" = 100,
	"4" = 400,
	"5" = 2000,
}

func add_score(lines: int):
	var points = score_table[str(lines)]
	score += points
