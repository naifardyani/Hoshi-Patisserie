extends Node
class_name BattleStats

#State Battle
var max_hp : int = 100
var hp : int = 100
var max_sp : int = 100
var sp : int = 60

var max_satisfaction: int = 100
var satisfaction: int = 0

var current_turn: int = 1
var max_turn: int = 7


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
