extends Node3D

func _ready():
	# 1. Bikin Lampu
	var light = DirectionalLight3D.new()
	light.rotation_degrees = Vector3(-45, -45, 0)
	add_child(light)

	# 2. Bikin Lantai
	var floor_mesh = PlaneMesh.new()
	floor_mesh.size = Vector2(50, 50)
	var floor_instance = MeshInstance3D.new()
	floor_instance.mesh = floor_mesh
	
	var floor_body = StaticBody3D.new()
	var floor_col = CollisionShape3D.new()
	var floor_shape = BoxShape3D.new()
	floor_shape.size = Vector3(50, 1, 50)
	floor_col.shape = floor_shape
	floor_body.add_child(floor_col)
	floor_body.add_child(floor_instance)
	add_child(floor_body)

	# 3. Bikin Kotak Merah
	var box_mesh = BoxMesh.new()
	var mat_red = StandardMaterial3D.new()
	mat_red.albedo_color = Color.RED
	var box_red = MeshInstance3D.new()
	box_red.mesh = box_mesh
	box_red.material_override = mat_red
	box_red.position = Vector3(-5, 2, -10)
	add_child(box_red)

	# 4. Bikin Kotak Biru
	var mat_blue = StandardMaterial3D.new()
	mat_blue.albedo_color = Color.BLUE
	var box_blue = MeshInstance3D.new()
	box_blue.mesh = box_mesh
	box_blue.material_override = mat_blue
	box_blue.position = Vector3(5, 2, -10)
	add_child(box_blue)

	# 5. Panggil Player
	var player_script = load("res://scripts/Player.gd")
	var player = CharacterBody3D.new()
	player.set_script(player_script)
	player.position = Vector3(0, 1, 0)
	add_child(player)

	# 6. Teks di Layar
	var canvas = CanvasLayer.new()
	add_child(canvas)
	var label = Label.new()
	label.text = "GESER LAYAR BRO!"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	label.set_anchors_preset(Control.PRESET_FULL_RECT)
	label.position.y = 50
	label.add_theme_font_size_override("font_size", 40)
	label.add_theme_color_override("font_color", Color.WHITE)
	canvas.add_child(label)
