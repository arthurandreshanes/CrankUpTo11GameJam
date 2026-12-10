extends RefCounted

var right_hand: Sprite2D
var left_hand: Sprite2D

var follow_speed: float = 15.0
var starting_position: Vector2

func setup(hand: Sprite2D) -> void:
	starting_position = hand.position


func update_hand(hand: Sprite2D, delta: float, mouse_position: Vector2, action: String) -> void:
	var weight = 1.0 - exp(-follow_speed * delta)
	var target: Vector2
	
	if Input.is_action_pressed(action):
		target = mouse_position
	else:
		target = starting_position
		
	hand.position = hand.position.lerp(target, weight)
