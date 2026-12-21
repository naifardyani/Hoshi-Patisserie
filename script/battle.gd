extends Control

@export var skill_card_scene: PackedScene

var stats : BattleStats
var queue : CustomerQueue
var view : BattleView

var is_guarding: bool = false
var assist_used: bool = false
var active_deck_index: int = 0

var _day: int = 1
var is_player_turn: bool = true
var _battle_over: bool = false
var _is_serving: bool = false

var last_flavor:String = "NEUTRAL"
var craving_locks: Array[Dictionary] = [
	{"tag": "WARM", "broken": false},
	{"tag": "CRISP", "broken": false},
	{"tag": "FUDGY", "broken": false}
]

#take data skill from skill_database.gd
var technique_skills: Array[Dictionary] =  SkillDatabase.get_equipped_technique()
var basic_skills: Array[Dictionary] =  SkillDatabase.get_basic_actions()

var _camera_tween: Tween
var _deck_tween: Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
