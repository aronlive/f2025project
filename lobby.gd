
extends CanvasLayer

func _ready():
    get_node("PlayButton").pressed.connect(_on_play)
    get_node("StoreButton").pressed.connect(_on_store)
    get_node("CharacterButton").pressed.connect(_on_characters)
    get_node("PetButton").pressed.connect(_on_pets)

func _on_play():
    get_node("Title").text = "BUSCANDO PARTIDA..."

func _on_store():
    get_node("Title").text = "TIENDA"

func _on_characters():
    get_node("Title").text = "SELECCION DE PERSONAJES"

func _on_pets():
    get_node("Title").text = "MASCOTAS"
