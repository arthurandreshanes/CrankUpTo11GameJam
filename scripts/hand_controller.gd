extends RefCounted

var right_hand: Sprite2D
var left_hand: Sprite2D

var follow_speed: float = 15.0
var starting_position: Vector2
var collision_offset: Vector2 = Vector2.ZERO
var is_moving = false

func setup(hand: Sprite2D, collision_shape: CollisionShape2D = null) -> void:
	starting_position = hand.position
	if collision_shape != null:
			collision_offset = collision_shape.position - hand.position

func update_hand(
	hand: Sprite2D,
	delta: float,
	mouse_position: Vector2,
	action: String,
	collision_shape: CollisionShape2D = null
) -> void:
	
	var weight = 1.0 - exp(-follow_speed * delta)
	var target: Vector2

	
	if Input.is_action_pressed(action):
		target = mouse_position
		is_moving = true
	else:
		is_moving = false
		target = starting_position
		
	hand.position = hand.position.lerp(target, weight)
	if collision_shape != null:
			collision_shape.position = hand.position + collision_offset
