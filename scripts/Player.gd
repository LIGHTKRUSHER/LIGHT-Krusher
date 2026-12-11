extends CharacterBody3D
var speed = 10.0
var touch_sensitivity = 0.005
var gravity = 9.8
var camera: Camera3D

func _ready():
	# Bikin Kamera
	camera = Camera3D.new()
	camera.position = Vector3(0, 1.5, 0)
	camera.current = true
	add_child(camera)
	
	# Bikin Badan Fisik
	var col = CollisionShape3D.new()
	var shape = CapsuleShape3D.new()
	col.shape = shape
	add_child(col)

func _unhandled_input(event):
	if event is InputEventScreenDrag:
		# Layar Kanan: Noleh
		if event.position.x > get_viewport().get_visible_rect().size.x / 2:
			rotate_y(-event.relative.x * touch_sensitivity)
			camera.rotate_x(-event.relative.y * touch_sensitivity)
			camera.rotation.x = clamp(camera.rotation.x, -PI/2 + 0.1, PI/2 - 0.1)
		# Layar Kiri: Jalan
		else:
			var move_dir = Vector3(event.relative.x, 0, event.relative.y).normalized()
			velocity.x = move_dir.x * speed
			velocity.z = move_dir.z * speed
	elif event is InputEventScreenTouch and not event.pressed:
		# Kalo jari diangkat, berhenti jalan
		velocity.x = 0
		velocity.z = 0

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta
	move_and_slide()
