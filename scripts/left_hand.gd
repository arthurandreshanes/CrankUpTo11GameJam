extends Sprite2D

@export var left_hand_open_texture: Texture2D
@export var left_hand_closed_texture: Texture2D
@export var left_hand_gun_idle_texture: Texture2D
@export var left_hand_gun_shoot_texture: Texture2D

@onready var left_hand: Sprite2D = $"."

var is_closed: bool = false

var hand_functions = preload("res://scripts/hand_controller.gd").new()


func _ready() -> void:
	hand_functions.setup(left_hand)

# RIGHT HAND
func _process(delta: float) -> void:
	# HAND TEXTURES
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		is_closed = true
		texture = left_hand_gun_shoot_texture
	else:
		texture = left_hand_gun_idle_texture
	
	hand_functions.update_hand(
		self,
		delta,
		get_viewport().get_mouse_position(),
        "Q"
	)
