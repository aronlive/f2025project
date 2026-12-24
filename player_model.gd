
extends Node3D

@export var model_path: String = "res://assets/characters/player.glb"

var model: Node3D
var animation_player: AnimationPlayer

func _ready():
    load_character()

func load_character():
    if not ResourceLoader.exists(model_path):
        push_warning("No se encontró player.glb")
        return

    var scene = load(model_path)

    if scene == null:
        push_error("No se pudo cargar el modelo 3D")
        return

    model = scene.instantiate()
    add_child(model)

    model.position = Vector3.ZERO
    model.rotation_degrees = Vector3.ZERO
    model.scale = Vector3.ONE

    animation_player = find_animation_player(model)

    if animation_player:
        play_idle()

func find_animation_player(node: Node) -> AnimationPlayer:
    if node is AnimationPlayer:
        return node

    for child in node.get_children():
        var result = find_animation_player(child)
        if result:
            return result

    return null

func play_idle():
    if animation_player == null:
        return

    var animations = animation_player.get_animation_list()

    for animation in animations:
        if animation.to_lower().contains("idle"):
            animation_player.play(animation)
            return

    if animations.size() > 0:
        animation_player.play(animations[0])
