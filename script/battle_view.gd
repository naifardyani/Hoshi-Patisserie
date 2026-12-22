class_name BattleView
extends Node

@export var skill_card_scene: PackedScene

#signals to battle.gd
signal card_focused(card: SkillCard)
signal card_activated(card: SkillCard)
signal deck_switch_requested(deck_index: int)

@onready var card_viewport: Control = %CardViewport
@onready var technique_deck: HBoxContainer = %TechniqueDeck
@onready var basic_deck: HBoxContainer = %BasicDeck
@onready var assist_deck: HBoxContainer = %AssistDeck

@onready var tab_technique: Button = %TabTechniques
@onready var tab_assist: Button = %TabAssist
@onready var tab_basic: Button = %TabBasic

@onready var hp_bar: ProgressBar = %HPBar
@onready var hp_label: Label = %HPLabel
@onready var sp_bar: ProgressBar = %SPBar
@onready var sp_label: Label = %SPLabel
@onready var satisfaction_bar: ProgressBar = %SatisfactionBar
@onready var satisfaction_label: Label = %SatisfactionLabel
@onready var turn_label: Label = %TurnLabel
@onready var last_flavor_label: Label = %LastFlavorLabel
@onready var reaction_label: Label = %ReactionLabel
@onready var craving_lock_row: HBoxContainer = %CravingLocksRow

var _deck: Array[HBoxContainer] = []
var _tabs: Array[Button] = []
var _current_deck_index : int = -1
var _deck_tween: Tween
var _deck_home_x: Array[float]
var _slide_distance: float = 700.0

var _camera_tween: Tween

#take data skill from skill_database.gd
var technique_skills: Array[Dictionary] =  SkillDatabase.get_equipped_technique()
var basic_skills: Array[Dictionary] =  SkillDatabase.get_basic_actions()

# AFTER THIS ALL ABT CARDS UI/UX BEHAVIOUR
func _spawn_deck(container: HBoxContainer, skills: Array[Dictionary], card_type: SkillDatabase.CardType) -> void:
	for child: Node in container.get_children():
		child.queue_free()
	
	var is_tech: bool = (card_type == SkillDatabase.CardType.TECHNIQUE)
	for data: Dictionary in skills:
		var card: SkillCard = skill_card_scene.instantiate() as SkillCard
		container.add_child(card)
		card.setup(data, is_tech, card_type)
		card.card_focused.connect(_on_card_focused)
		card.card_activated.connect(_on_card_activated)
		
		
func populate_decks(techniques: Array[Dictionary], basics: Array[Dictionary], assist: Array[Dictionary]) -> void:
	_spawn_deck(technique_deck, techniques, SkillDatabase.CardType.TECHNIQUE)
	_spawn_deck(basic_deck, basics, SkillDatabase.CardType.BASIC)
	_spawn_deck(assist_deck, assist, SkillDatabase.CardType.ASSIST)

func _focus_first_card(container: HBoxContainer) -> void:
	if container.get_child_count() > 0:
		var first_card: Control = container.get_child(0) as Control
		first_card.call_deferred("grab_focus")
		
func _on_card_focused(card: SkillCard) -> void:
	card_focused.emit(card)
	
func _on_card_activated(card: SkillCard) -> void:
	card_activated.emit(card)
	
func _update_tab_visual(active_index: int) -> void:
	for i: int in range(_tabs.size()):
		_tabs[i].modulate = Color.WHITE if i == active_index else Color(0.55, 0.55, 0.55)
	
func slide_to_deck(deck_index: int, animate: bool) -> void:
	if _deck.is_empty() or deck_index < 0 or deck_index >=  _deck.size():
		return
		
	if _deck_tween and _deck_tween.is_valid():
		_deck_tween.kill() 
		
	var prev_index: int = _current_deck_index
	_current_deck_index =  deck_index
	_update_tab_visual(deck_index)
		
	if not animate or prev_index == deck_index or prev_index == -1:
		for i: int in  range(_deck.size()):
			_deck[i].visible = (i == deck_index)
			_deck[i].position.x = _deck_home_x[i]
		_focus_first_card(_deck[deck_index])
		return
			
	for i: int in range(_deck.size()):
		_deck[i].visible = (i == prev_index or i == deck_index)
	
	var outgoing: HBoxContainer = _deck[prev_index]
	var incoming: HBoxContainer = _deck[deck_index]
	var dir: float = 1.0 if deck_index > prev_index else -1.0
	
	incoming.position.x = _deck_home_x[deck_index] + (dir * _slide_distance)
	
	_deck_tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_CUBIC). set_ease(Tween.EASE_OUT)
	_deck_tween.tween_property(outgoing, "position:x", _deck_home_x[prev_index] - (dir * _slide_distance), 0.16)
	_deck_tween.tween_property(incoming, "position:x", _deck_home_x[deck_index], 0.16)
	_deck_tween.chain().tween_callback(func() -> void:
			for i: int in range(_deck.size()):
				_deck[i].visible = (i == deck_index)
				_deck[i].position.x = _deck_home_x[i]
	)
	
	_focus_first_card(incoming)

func close_all_decks() -> void:
	if _deck_tween and _deck_tween.is_valid():
		_deck_tween.kill() 
		
	var focused: Control = get_viewport().gui_get_focus_owner()
	if focused != null:
		for deck: HBoxContainer in _deck:
			if deck.is_ancestor_of(focused):
				focused.release_focus()
				break
		
	_current_deck_index = -1
	for i: int in range(_deck.size()):
		_deck[i].visible = false
		_deck[i].position.x = _deck_home_x[i]
	_update_tab_visual(-1)
	
# AFTER THIS ALL ABT HUD
func update_stats(stats: BattleStats) -> void:
	if hp_bar != null:
		hp_bar.max_value = stats.max_hp
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_deck = [technique_deck, basic_deck, assist_deck]
	_tabs = [tab_technique, tab_basic, tab_assist]
	
	_deck_home_x = [
		technique_deck.position.x,
		basic_deck.position.x,
		assist_deck.position.x
	]
	
	if card_viewport.size.x > 0.0:
		_slide_distance = card_viewport.size.x + 40.0
	
	tab_technique.pressed.connect(func() -> void:  deck_switch_requested.emit(SkillDatabase.CardType.TECHNIQUE))
	tab_basic.pressed.connect(func() -> void:  deck_switch_requested.emit(SkillDatabase.CardType.BASIC))
	tab_assist.pressed.connect(func() -> void:  deck_switch_requested.emit(SkillDatabase.CardType.ASSIST))
	
	close_all_decks()
