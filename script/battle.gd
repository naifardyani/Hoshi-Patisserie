extends Control

@export var skill_card_scene: PackedScene
const DEFAULT_SKILL_CARD_PATH: String = "res://scene/skill_card.tscn"


@onready var stage_layer: Control = find_child("Stagelayer", true, false)
@onready var stage_layer: Control = find_child("Stagelayer", true, false)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
