extends CharacterBody3D

var speed = 5.0
var jump_velocity = 4.5
var mouse_sensitivity = 0.005
var touch_sensitivity = 0.01

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready():
	# Menyembunyikan kursor (buat ngetes di PC)
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	# Noleh pakai Mouse (kalau dites di PC)
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
	# Noleh pakai Geser Layar HP
	if event is InputEventScreenDrag and event.position.x > get_viewport().get_visible_rect().size.x / 2:
		rotate_y(-event.relative.x * touch_sensitivity)

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	# Pergerakan (Sementara pakai tombol arah dulu, nanti kita ganti joystick)
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()
