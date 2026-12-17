extends Control

@export var skill_card_scene: PackedScene
const DEFAULT_SKILL_CARD_PATH: String = "res://scene/skill_card.tscn"

#reference nodes
@onready var parallax_rig: Control = find_child("ParallaxRig", true, false)

@onready var background_layer: Control = find_child("BackgroundLayer", true, false)
@onready var station_bg: TextureRect = find_child("StageBackground", true, false)

@onready var customer_area: Control = find_child("CustomerArea", true, false)

@onready var customer_portrait: TextureRect = find_child("CustomerPortrait", true, false)
@onready var satisfaction_bar: ProgressBar = find_child("SatisfactionBar", true, false)
@onready var satisfaction_label: Label = find_child("SatisfactionLabel", true, false)
@onready var reaction_bubble: PanelContainer = find_child("ReactionBubble", true, false)
@onready var reaction_label: Label = find_child("ReactionLabel", true, false)


@onready var counter_table: TextureRect = find_child("CounterTable", true, false)
@onready var plating_board: PanelContainer = find_child("PlatingBoard", true, false)
@onready var last_flavor_label: Label = find_child("LastFlavorLabel", true, false)
@onready var pastry_preview: TextureRect = find_child("PastryPreview", true, false)
@onready var craving_locks_row: HBoxContainer = find_child("CravingLocksRow", true, false)

@onready var status_panel: PanelContainer = find_child("StatusPanel", true, false)
@onready var day_header_panel: Label = find_child("DayHeaderLabel", true, false)
@onready var hp_bar: ProgressBar = find_child("HPBar", true, false)
@onready var hp_value_label: Label = find_child("HPLabel", true, false)
@onready var sp_bar: ProgressBar = find_child("SPBar", true, false)
@onready var sp_value_label: Label = find_child("SPLabel", true, false)
@onready var turn_label: Label = find_child("TurnLabel", true, false)

@onready var hand_hud: Control = find_child("HandHUD", true, false)
@onready var skill_info_banner: PanelContainer = find_child("SkillInfoBanner", true, false)
@onready var skill_tittle_label: Label = find_child("SkillTitleLabel", true, false)
@onready var skill_desc_label: Label = find_child("SkillDescLabel", true, false)
@onready var clash_warning_label: Label = find_child("ClashWarningLabel", true, false)

@onready var deck_switcher: HBoxContainer = find_child("DeckSwitcher", true, false)
@onready var tab_technique: Button = find_child("TabTechniques", true, false)
@onready var basic_technique: Button = find_child("BasicTechniques", true, false)
@onready var card_viewport: Control = find_child("CardViewport", true, false)
@onready var technique_deck: HBoxContainer = find_child("TechniqueDeck", true, false)
@onready var basic_deck: HBoxContainer = find_child("BasicDeck", true, false)

@onready var assist_button: Button = find_child("AssistCardButton", true, false)
@onready var finisher_button: Button = find_child("FinisherButton", true, false)

#State Battle
var max_hp : int = 100
var hp : int = 100
var max_sp : int = 100
var sp : int = 60

var max_satisfaction: int = 100
var satisfaction: int = 0

var current_turn: int = 1
var max_turn: int = 7
var is_guarding: bool = false
var assist_used: bool = false
var is_player_turn: bool = true
var active_deck_index: int = 0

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
