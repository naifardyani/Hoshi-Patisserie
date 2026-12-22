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

#ALL ABT MAIN BATTLE LOGIC
func _start_battle() -> void:
	stats = BattleStats.new()
	add_child(stats)
	
	var night_data: Dictionary = NightDatabase.get_night(_day)

func _refresh_ui() -> void:
	view.update_stats(stats)
	view.set_last_flavor(last_flavor)
	view.render_locks(queue.locks)
	view.set_finisher_enabled(is_player_turn and not _battle_over and not _is_serving and queue.all_lock_broken())

#ALL ABT CARDS BEHAVIOUR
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
