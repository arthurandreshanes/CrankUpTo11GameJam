extends CharacterBody3D

@export var mouse_sensitivity: float = 0.001 
@onready var head: Node3D = $head
@onready var eye_camera: Camera3D = $head/EyeCamera
@onready var camera_start_position = eye_camera.position

const SPEED = 5
const JUMP_VELOCITY = 5

var max_speed = 10

var tilt_angle = float(0.05)
var tilt_speed = float(3.0)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta * 1.5

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("Left", "Right", "Forward", "Back")
	var forward := -head.global_transform.basis.z
	var right := head.global_transform.basis.x

	var direction := (right * input_dir.x + forward * -input_dir.y).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	move_and_slide()

func _process(delta: float) -> void:
	var weight = 1.0 - exp(-tilt_speed * delta)
	
	# Horizontal rotation (Z)
	if Input.is_action_pressed("Right"): # Rotate right
		eye_camera.rotation.z = lerp(eye_camera.rotation.z, -tilt_angle, weight)
	elif Input.is_action_pressed("Left"): # Rotate left
		eye_camera.rotation.z = lerp(eye_camera.rotation.z, tilt_angle, weight)
	else:
		eye_camera.rotation.z = lerp(eye_camera.rotation.z, 0.0, weight)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var relative = event.relative * mouse_sensitivity
		head.rotate_y(-relative.x)
		eye_camera.rotate_x(-relative.y)
		eye_camera.rotation.x = clamp(eye_camera.rotation.x, -1.3, 1.3)
