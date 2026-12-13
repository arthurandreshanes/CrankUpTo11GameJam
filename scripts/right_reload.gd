extends Area2D

var exit_reload_area: bool = false
var enter_reload_area: bool = false

func on_right_reload_area_entered(area: Area2D):
	if area.name == "RightHandArea":
		enter_reload_area = true
		
func on_right_reload_area_exited(area: Area2D):
	if area.name == "RightHandArea":
		exit_reload_area = true

func _process(_delta: float) -> void:
	if enter_reload_area:
		print("entered")
		enter_reload_area = false

	if exit_reload_area:
		print("exited")
		exit_reload_area = false
