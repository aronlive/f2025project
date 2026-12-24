
extends Node3D

var character: Node3D

func _ready():
    create_environment()
    create_character()
    create_lobby()

    $LobbyUI/PlayButton.pressed.connect(_on_play)
    $LobbyUI/StoreButton.pressed.connect(_on_store)
    $LobbyUI/CharacterButton.pressed.connect(_on_characters)
    $LobbyUI/PetButton.pressed.connect(_on_pets)

func _process(delta):
    if character:
        character.rotation.y += delta * 0.35

func make_material(color: Color, metallic := 0.0):
    var mat = StandardMaterial3D.new()
    mat.albedo_color = color
    mat.metallic = metallic
    mat.roughness = 0.65
    return mat

func add_box(parent, node_name, size, pos, mat):
    var obj = MeshInstance3D.new()
    obj.name = node_name
    var mesh = BoxMesh.new()
    mesh.size = size
    obj.mesh = mesh
    obj.position = pos
    obj.material_override = mat
    parent.add_child(obj)
    return obj

func add_capsule(parent, node_name, radius, height, pos, mat, scale := Vector3.ONE):
    var obj = MeshInstance3D.new()
    obj.name = node_name
    var mesh = CapsuleMesh.new()
    mesh.radius = radius
    mesh.height = height
    obj.mesh = mesh
    obj.position = pos
    obj.scale = scale
    obj.material_override = mat
    parent.add_child(obj)
    return obj

func add_sphere(parent, node_name, radius, pos, mat, scale := Vector3.ONE):
    var obj = MeshInstance3D.new()
    obj.name = node_name
    var mesh = SphereMesh.new()
    mesh.radius = radius
    mesh.height = radius * 2.0
    obj.mesh = mesh
    obj.position = pos
    obj.scale = scale
    obj.material_override = mat
    parent.add_child(obj)
    return obj

func create_environment():
    var env = WorldEnvironment.new()
    var environment = Environment.new()
    environment.background_mode = Environment.BG_COLOR
    environment.background_color = Color(0.025, 0.045, 0.10)
    environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    environment.ambient_light_color = Color(0.65, 0.72, 0.9)
    environment.ambient_light_energy = 0.8
    env.environment = environment
    add_child(env)

    var sun = DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-45, -30, 0)
    sun.light_energy = 1.5
    sun.shadow_enabled = true
    add_child(sun)

    var floor_mat = make_material(Color(0.055, 0.09, 0.14))
    var floor = MeshInstance3D.new()
    var floor_mesh = PlaneMesh.new()
    floor_mesh.size = Vector2(50, 50)
    floor.mesh = floor_mesh
    floor.material_override = floor_mat
    floor.position.y = -0.12
    add_child(floor)

    var platform = MeshInstance3D.new()
    var platform_mesh = CylinderMesh.new()
    platform_mesh.top_radius = 1.5
    platform_mesh.bottom_radius = 1.7
    platform_mesh.height = 0.18
    platform.mesh = platform_mesh
    platform.material_override = make_material(Color(0.9, 0.48, 0.06), 0.5)
    platform.position.y = 0.02
    add_child(platform)

    add_box(self, "BackWall", Vector3(12, 5, 0.3), Vector3(0, 2.5, -4), make_material(Color(0.07, 0.12, 0.2)))

func create_character():
    character = Node3D.new()
    character.name = "Character"
    character.position.y = 0.15
    add_child(character)

    var skin = make_material(Color(0.72, 0.46, 0.31))
    var shirt = make_material(Color(0.06, 0.13, 0.24))
    var pants = make_material(Color(0.10, 0.12, 0.16))
    var boots = make_material(Color(0.025, 0.03, 0.045))
    var hair = make_material(Color(0.045, 0.025, 0.018))
    var armor = make_material(Color(0.75, 0.34, 0.045), 0.35)

    # Piernas
    add_capsule(character, "LeftLeg", 0.16, 0.95, Vector3(-0.19, 0.68, 0), pants)
    add_capsule(character, "RightLeg", 0.16, 0.95, Vector3(0.19, 0.68, 0), pants)

    # Botas
    add_box(character, "LeftBoot", Vector3(0.30, 0.18, 0.42), Vector3(-0.19, 0.12, 0.08), boots)
    add_box(character, "RightBoot", Vector3(0.30, 0.18, 0.42), Vector3(0.19, 0.12, 0.08), boots)

    # Torso y cintura
    add_box(character, "Waist", Vector3(0.58, 0.3, 0.34), Vector3(0, 1.28, 0), pants)
    add_capsule(character, "Torso", 0.36, 0.95, Vector3(0, 1.78, 0), shirt, Vector3(1.0, 1.0, 0.75))

    # Chaleco
    add_box(character, "ChestArmor", Vector3(0.58, 0.48, 0.12), Vector3(0, 1.83, -0.24), armor)

    # Cuello y cabeza
    add_capsule(character, "Neck", 0.11, 0.25, Vector3(0, 2.32, 0), skin)
    add_sphere(character, "Head", 0.27, Vector3(0, 2.65, 0), skin, Vector3(0.9, 1.15, 0.9))
    add_sphere(character, "Hair", 0.25, Vector3(0, 2.83, 0), hair, Vector3(1.0, 0.55, 1.0))

    # Brazos
    var left_arm = add_capsule(character, "LeftArm", 0.13, 0.85, Vector3(-0.48, 1.78, 0), shirt)
    left_arm.rotation_degrees.z = 12

    var right_arm = add_capsule(character, "RightArm", 0.13, 0.85, Vector3(0.48, 1.78, 0), shirt)
    right_arm.rotation_degrees.z = -12

    # Guantes
    add_sphere(character, "LeftHand", 0.13, Vector3(-0.52, 1.31, 0), boots)
    add_sphere(character, "RightHand", 0.13, Vector3(0.52, 1.31, 0), boots)

    # Mochila
    add_box(character, "Backpack", Vector3(0.42, 0.55, 0.22), Vector3(0, 1.82, 0.28), armor)

func create_lobby():
    $LobbyUI/Title.text = "FF2025 ARONLIVE"

func _on_play():
    $LobbyUI/Title.text = "PROXIMAMENTE: PARTIDA"

func _on_store():
    $LobbyUI/Title.text = "TIENDA"

func _on_characters():
    $LobbyUI/Title.text = "PERSONAJES"

func _on_pets():
    $LobbyUI/Title.text = "MASCOTAS"
