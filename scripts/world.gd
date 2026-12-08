extends Node3D

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")

func _ready() -> void:
	_setup_input()
	_create_environment()
	_create_ground()
	_create_landmarks()
	var player := PLAYER_SCENE.instantiate()
	player.position = Vector3(0, 0.2, 7)
	add_child(player)

func _setup_input() -> void:
	_add_key_action("move_forward", KEY_W)
	_add_key_action("move_forward", KEY_Z)
	_add_key_action("move_back", KEY_S)
	_add_key_action("move_left", KEY_A)
	_add_key_action("move_left", KEY_Q)
	_add_key_action("move_right", KEY_D)
	_add_key_action("jump", KEY_SPACE)

func _add_key_action(action_name: String, keycode: Key) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
	var event := InputEventKey.new()
	event.physical_keycode = keycode
	InputMap.action_add_event(action_name, event)

func _create_environment() -> void:
	var world_env := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sky_material := ProceduralSkyMaterial.new()
	sky_material.sky_top_color = Color(0.12, 0.28, 0.48)
	sky_material.sky_horizon_color = Color(0.65, 0.78, 0.88)
	sky_material.ground_bottom_color = Color(0.12, 0.16, 0.12)
	sky_material.ground_horizon_color = Color(0.45, 0.55, 0.42)
	sky.sky_material = sky_material
	environment.sky = sky
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.72, 0.79, 0.9)
	environment.ambient_light_energy = 0.7
	world_env.environment = environment
	add_child(world_env)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -32, 0)
	sun.light_energy = 1.25
	sun.shadow_enabled = true
	add_child(sun)

func _create_ground() -> void:
	var ground := StaticBody3D.new()
	ground.name = "TerrainPrototype"
	var mesh_instance := MeshInstance3D.new()
	var mesh := PlaneMesh.new()
	mesh.size = Vector2(180, 180)
	mesh.subdivide_width = 32
	mesh.subdivide_depth = 32
	mesh_instance.mesh = mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.19, 0.38, 0.2)
	material.roughness = 1.0
	mesh_instance.material_override = material
	ground.add_child(mesh_instance)
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(180, 0.5, 180)
	collision.shape = shape
	collision.position.y = -0.25
	ground.add_child(collision)
	add_child(ground)

func _create_landmarks() -> void:
	_make_block("Valdor - tour centrale", Vector3(0, 1.5, -22), Vector3(12, 3, 2), Color(0.58, 0.57, 0.48))
	_make_block("Tour ouest", Vector3(-14, 4, -24), Vector3(3, 8, 3), Color(0.48, 0.48, 0.44))
	_make_block("Tour est", Vector3(14, 4, -24), Vector3(3, 8, 3), Color(0.48, 0.48, 0.44))
	_make_block("Porte de Valdor", Vector3(0, 2, -21), Vector3(4, 4, 1), Color(0.28, 0.2, 0.13))
	_make_block("Château - silhouette", Vector3(0, 3, -36), Vector3(15, 6, 10), Color(0.68, 0.65, 0.55))
	_make_block("Colline nord", Vector3(-34, 5, -48), Vector3(28, 10, 24), Color(0.25, 0.34, 0.25))
	_make_block("Colline est", Vector3(38, 7, -58), Vector3(34, 14, 28), Color(0.27, 0.36, 0.27))

func _make_block(label: String, at: Vector3, dimensions: Vector3, tint: Color) -> void:
	var body := StaticBody3D.new()
	body.name = label
	body.position = at
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = dimensions
	mesh_instance.mesh = mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = tint
	material.roughness = 0.9
	mesh_instance.material_override = material
	body.add_child(mesh_instance)
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = dimensions
	collision.shape = shape
	body.add_child(collision)
	add_child(body)
