extends CharacterBody3D

var speed = 5.0
var touch_sensitivity = 0.005
var gravity = 9.8
var camera: Camera3D

func _ready():
	# Bikin Kamera Otomatis
	if not has_node("Camera3D"):
		camera = Camera3D.new()
		camera.name = "Camera3D"
		camera.position = Vector3(0, 1.5, 0)
		add_child(camera)
	else:
		camera = $Camera3D
	camera.current = true

	# Bikin Badan Karakter Otomatis
	if not has_node("CollisionShape3D"):
		var col = CollisionShape3D.new()
		col.name = "CollisionShape3D"
		var shape = CapsuleShape3D.new()
		col.shape = shape
		add_child(col)

func _unhandled_input(event):
	if event is InputEventScreenDrag:
		# Geser Kiri-Kanan (Badan)
		rotate_y(-event.relative.x * touch_sensitivity)
		# Geser Atas-Bawah (Kamera)
		if camera:
			camera.rotate_x(-event.relative.y * touch_sensitivity)
			camera.rotation.x = clamp(camera.rotation.x, -PI/2 + 0.1, PI/2 - 0.1)

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta

	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()
