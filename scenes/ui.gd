extends Control

@onready var score_label = $"Score Label"
var score: int = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	score_label.text = "score: " + str(score)


func _on_score_manager_score_update(new_score):
	score = new_score
	score_label.text = "score: " + str(score)
	
