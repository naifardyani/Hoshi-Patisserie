extends Control

const DECK_COUNT: int = 3

@export var skill_card_scene: PackedScene
var stats : BattleStats
var queue : CustomerQueue
@onready var view : BattleView = %BattleView

var is_guarding: bool = false
var assist_used: bool = false
var active_deck_index: int = -1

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
var assist_skills: Array[Dictionary] =  SkillDatabase.get_assist_cards() 

func _on_card_activated(card: SkillCard) -> void:
	if not is_player_turn:
		return
	var card_name: String = str(card.skill_data.get("name", ""))
	print("Klik -> %s | %s" % [SkillDatabase.CardType.keys()[card.card_type], card_name])
	_close_deck()

func _switch_deck(target: int) -> void:
	if not is_player_turn:
		return
	if target == active_deck_index:
		_close_deck()
		return
	active_deck_index =  target
	view.slide_to_deck(active_deck_index, true)

func _close_deck() -> void:
	active_deck_index = -1
	view.close_all_decks()
	
func _unhandled_input(event: InputEvent) -> void:
	if is_player_turn and active_deck_index != -1 and event.is_action_pressed("ui_cancel"):
		_close_deck()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	view.deck_switch_requested.connect(_switch_deck)
	view.card_activated.connect(_on_card_activated)
	
	view. populate_decks(technique_skills, basic_skills, assist_skills)
	view.close_all_decks()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
