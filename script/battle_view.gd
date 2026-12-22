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

@onready var tab_technique: Button = %TabTechnique
@onready var tab_assist: Button = %TabAssist
@onready var tab_basic: Button = %TabBasic

var _deck: Array[HBoxContainer] = []
var _tabs: Array[Button] = []
var _current_deck_index : int = 0
var _deck_tween: Tween
var _deck_home_x: float = 0.0
var _slide_distance: float = 700.0

var _camera_tween: Tween

#take data skill from skill_database.gd
var technique_skills: Array[Dictionary] =  SkillDatabase.get_equipped_technique()
var basic_skills: Array[Dictionary] =  SkillDatabase.get_basic_actions()

func _spawn_deck(container: HBoxContainer, skills: Array[Dictionary], card_type: SkillDatabase.CardType) -> void:
	for child: Node in technique_deck.get_children():
		child.queue_free()
	
	var is_tech: bool = (card_type == SkillDatabase.CardType.TECHNIQUE)
	for data: Dictionary in skills:
		var card: SkillCard = skill_card_scene.instantiate() as SkillCard
		container.add_child(card)
		card.setup(data, is_tech, card_type)
		
		
func populate_decks(techniques: Array[Dictionary], basics: Array[Dictionary], assist: Array[Dictionary]) -> void:
	_spawn_deck(technique_deck, techniques, SkillDatabase.CardType.TECHNIQUE)
	_spawn_deck(basic_deck, basics, SkillDatabase.CardType.BASIC)
	_spawn_deck(assist_deck, assist, SkillDatabase.CardType.ASSIST)

func _focus_first_card() -> void:
	if technique_deck.get_child_count() > 0:
		var first_card: Control = technique_deck.get_child(0)
		first_card.call_deferred("grab_focus")
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_deck = [technique_deck, basic_deck, assist_deck]
	_tabs = [tab_technique, tab_basic, tab_assist]
	
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
