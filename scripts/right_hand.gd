extends Sprite2D

@export var right_hand_open_texture: Texture2D
@export var right_hand_closed_texture: Texture2D
@export var right_hand_gun_idle_texture: Texture2D
@export var right_hand_gun_shoot_texture: Texture2D

@onready var right_hand: Sprite2D = $"."
@onready var right_hand_collision: CollisionShape2D = $"../RightHandCollisionShape2D"

var is_shooting: bool = false
var is_closed: bool = false

var hand_functions = preload("res://scripts/hand_controller.gd").new()

func _ready() -> void:
	hand_functions.setup(right_hand, right_hand_collision)

# RIGHT HAND
func _process(delta: float) -> void:
	hand_functions.update_hand(
		self,
		delta,
		get_viewport().get_mouse_position(),
		"E",
		right_hand_collision
	)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		if Input.is_action_pressed("E"):
			is_shooting = false
			is_closed = true
			texture = right_hand_closed_texture
		else:
			is_shooting = true
			is_closed = false
			texture = right_hand_gun_shoot_texture

	elif hand_functions.is_moving:
		is_shooting = false
		is_closed = false
		texture = right_hand_open_texture
	else:
		is_shooting = false
		is_closed = false
		texture = right_hand_gun_idle_texture
