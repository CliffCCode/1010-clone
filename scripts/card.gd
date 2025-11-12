extends Control
class_name  Card

@export var card_name: String = "Card"


@onready var label = $Label

# Called when the node enters the scene tree for the first time.
func _ready():
	label.text = card_name
