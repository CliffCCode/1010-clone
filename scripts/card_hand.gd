extends Node2D

@export var x_offset: int = 100
@export var y_offset: int = 300
@export var x_curve: Curve
@export var y_curve: Curve

var x_scale: int = 400
var y_scale: int = -50

var card_scene = preload("res://scenes/card.tscn")
var cards = []
var card: Card
var count: int = 0

func _ready():
	add_card()


func _process(delta):
	pass

# index cards from 0-1


func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			add_card()
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			remove_card()
	pass

func add_card():
	count += 1
	card = card_scene.instantiate()
	
	card.position = card_position(.5)
	card.card_name = "Card " + str(count)
	add_child(card)
	cards.append(card)
	arrange_cards()

func remove_card():
	var dead = cards.pop_front()
	dead.queue_free()
	arrange_cards()

func arrange_cards():
	var current_cards: int
	current_cards = cards.size()
	var step: float = 1.0/ (current_cards-1)
	var ratio: float = 0.0
	# Need to arrange it dynamically
	for card in cards:
		var tween = card.create_tween()
		tween.tween_property(card, "position", card_position(ratio) , 0.2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		ratio += step
		


func card_position(ratio:float) -> Vector2:
	var card_x = x_curve.sample(ratio) * x_scale + x_offset
	var card_y = y_curve.sample(ratio) * y_scale + y_offset
	return Vector2(card_x,card_y)
