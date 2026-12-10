extends Sprite2D

@export var right_hand_open_texture: Texture2D
@export var right_hand_closed_texture: Texture2D
@export var right_hand_gun_idle_texture: Texture2D
@export var right_hand_gun_shoot_texture: Texture2D

@onready var right_hand: Sprite2D = $"."

var is_closed: bool = false

var hand_functions = preload("res://scripts/hand_controller.gd").new()


func _ready() -> void:
	hand_functions.setup(right_hand)

# RIGHT HAND
func _process(delta: float) -> void:
	# HAND TEXTURES
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		is_closed = true
		texture = right_hand_gun_shoot_texture
	else:
		texture = right_hand_gun_idle_texture

	hand_functions.update_hand(
		self,
		delta,
		get_viewport().get_mouse_position(),
        "E"
	)
