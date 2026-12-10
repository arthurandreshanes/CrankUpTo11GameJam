extends CanvasLayer

@onready var left_hand_area: Area2D = $LeftHandArea
@onready var left_reload_area: Area2D = $LeftReloadArea

@onready var left_reload_bg: Sprite2D = $LeftReloadArea/LeftCollisionShape2D/LeftReloadBG
@onready var right_reload_bg: Sprite2D = $RightReloadArea/RightCollisionShape2D/RightReloadBG


var is_visible: bool = false

func _ready() -> void:
	left_hand_area.area_entered.connect(_on_left_hand_area_entered)
	left_hand_area.area_exited.connect(_on_left_hand_area_exited)


func _on_left_hand_area_entered(area: Area2D) -> void:
	if area == left_reload_area:
		print("Left hand entered reload area!")


func _on_left_hand_area_exited(area: Area2D) -> void:
	if area == left_reload_area:
		print("Left hand exited reload area!")


func _process(delta: float) -> void:
	is_visible = Input.is_action_pressed("Q") or Input.is_action_pressed("E")

	right_reload_bg.visible = is_visible
	left_reload_bg.visible = is_visible
