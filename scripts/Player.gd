extends CharacterBody3D

@onready var camera = $Camera3D

var speed = 5.0
var jump_velocity = 4.5
var touch_sensitivity = 0.005

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _unhandled_input(event):
	if event is InputEventScreenDrag:
		# Geser Kiri-Kanan (Badan Karakter)
		rotate_y(-event.relative.x * touch_sensitivity)
		# Geser Atas-Bawah (Kamera)
		camera.rotate_x(-event.relative.y * touch_sensitivity)
		# Batasi biar kepala gak muter 360 derajat
		camera.rotation.x = clamp(camera.rotation.x, -PI/2 + 0.1, PI/2 - 0.1)

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()
