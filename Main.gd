extends Node3D

func _ready():
	# Paksa layar jadi Landscape (Mendatar)
	DisplayServer.screen_set_orientation(DisplayServer.SCREEN_LANDSCAPE)
	
	# Bikin Langit & Lampu
	var env = Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.2, 0.3, 0.5)
	var world_env = WorldEnvironment.new()
	world_env.environment = env
	add_child(world_env)
	
	var light = DirectionalLight3D.new()
	light.rotation_degrees = Vector3(-45, -45, 0)
	add_child(light)

	# Bikin Lantai
	var floor_instance = MeshInstance3D.new()
	var floor_mesh = PlaneMesh.new()
	floor_mesh.size = Vector2(100, 100)
	floor_instance.mesh = floor_mesh
	var floor_mat = StandardMaterial3D.new()
	floor_mat.albedo_color = Color(0.3, 0.3, 0.3)
	floor_instance.material_override = floor_mat
	add_child(floor_instance)

	# Bikin Kotak-kotak Rintangan Warna-warni
	for i in range(10):
		var wall = MeshInstance3D.new()
		wall.mesh = BoxMesh.new()
		var mat = StandardMaterial3D.new()
		mat.albedo_color = Color(randf(), randf(), randf())
		wall.material_override = mat
		wall.position = Vector3(randf_range(-20, 20), 2, randf_range(-30, -10))
		add_child(wall)

	# Panggil Karakter (Player)
	var player = CharacterBody3D.new()
	player.set_script(load("res://scripts/Player.gd"))
	player.position = Vector3(0, 1, 0)
	add_child(player)

	# Bikin HUD (UI)
	var canvas = CanvasLayer.new()
	add_child(canvas)
	
	# Titik Bidik (Crosshair)
	var crosshair = ColorRect.new()
	crosshair.color = Color.WHITE
	crosshair.size = Vector2(10, 10)
	crosshair.set_anchors_preset(Control.PRESET_CENTER)
	canvas.add_child(crosshair)

	# Tombol Tembak
	var fire_btn = Button.new()
	fire_btn.text = "TEMBAK"
	fire_btn.size = Vector2(100, 100)
	fire_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	fire_btn.position = Vector2(-120, -120)
	canvas.add_child(fire_btn)
	
	# Joystick (Visual)
	var joy = ColorRect.new()
	joy.color = Color(1, 1, 1, 0.5)
	joy.size = Vector2(150, 150)
	joy.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	joy.position = Vector2(50, -200)
	canvas.add_child(joy)

	# Teks Petunjuk
	var label = Label.new()
	label.text = "GESER LAYAR KANAN BUAT NOLEH, KIRI BUAT JALAN"
	label.set_anchors_preset(Control.PRESET_CENTER_TOP)
	label.position.y = 20
	canvas.add_child(label)
