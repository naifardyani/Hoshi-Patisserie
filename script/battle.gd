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

@onready var technique_deck: HBoxContainer = %TechniqueDeck

#take data skill from skill_database.gd
var technique_skills: Array[Dictionary] =  SkillDatabase.get_equipped_technique()
var basic_skills: Array[Dictionary] =  SkillDatabase.get_basic_actions()

var _camera_tween: Tween
var _deck_tween: Tween

func _spawn_deck(container: HBoxContainer, skills: Array[Dictionary], is_tech: bool) -> void:
	for data: Dictionary in skills:
		var card: SkillCard = skill_card_scene.instantiate() as SkillCard
		container.add_child(card)
		card.setup(data, is_tech)
		
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_spawn_deck(technique_deck, technique_skills, true)
	
	if technique_deck.get_child_count() > 0:
		var first_card: Control = technique_deck.get_child(0)
		first_card.call_deferred("grab_focus")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
