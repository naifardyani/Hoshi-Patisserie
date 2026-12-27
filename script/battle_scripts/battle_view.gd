class_name BattleView
extends Node

@export var skill_card_scene: PackedScene
@export var enter_duration: float = 0.18
@export var exit_duration: float = 0.14
@export var portrait_sets: Array[CharacterPortraitSet] = []

#signals to battle.gd
signal card_focused(card: SkillCard)
signal card_activated(card: SkillCard)
signal deck_switch_requested(deck_index: int)
signal finisher_pressed
signal custommer_pressed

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
@onready var satisfaction_bar: TextureProgressBar = %SatisfactionBar
@onready var satisfaction_label: Label = %SatisfactionLabel
@onready var turn_label: Label = %TurnLabel
@onready var last_flavor_label: Label = %LastFlavorLabel
@onready var reaction_label: Label = %ReactionLabel
@onready var craving_lock_row: HBoxContainer = %CravingLocksRow
@onready var finisher_button: Button = %FinisherButton

@onready var customer_portrait: TextureButton = %CustomerPortrait

@onready var collapsible_button: Button = %CollapseButton
@onready var customer_info_panel: PanelContainer = %CustomerInfoPanel
@onready var customer_name_label: Label = %CustomerNameLabel
@onready var customer_desc_label: Label = %CustomerDescLabel

var _deck: Array[HBoxContainer] = []
var _tabs: Array[Button] = []
var _current_deck_index : int = -1
var _deck_tween: Tween
var _deck_home_pos: Array[Vector2]
var _slide_distance: float = 280.0
var _assist_available: bool = true

var _portrait_map: Dictionary ={}
var _active_portraits: CharacterPortraitSet = null
var _portrait_tween: Tween
var _portrait_base_x: float = 0.0
var _has_portrait_base: bool = false

var _is_info_open: bool = true
var _info_tween: Tween

#take data skill from skill_database.gd
var technique_skills: Array[Dictionary] =  SkillDatabase.get_equipped_technique()
var basic_skills: Array[Dictionary] =  SkillDatabase.get_basic_actions()

# AFTER THIS ALL ABT CARDS UI/UX BEHAVIOUR
func populate_decks(techniques: Array[Dictionary], basics: Array[Dictionary], assist: Array[Dictionary]) -> void:
	_spawn_deck(technique_deck, techniques, SkillDatabase.CardType.TECHNIQUE)
	_spawn_deck(assist_deck, assist, SkillDatabase.CardType.ASSIST)
	_spawn_deck(basic_deck, basics, SkillDatabase.CardType.BASIC)

func set_assist_available(available: bool) -> void:
	_assist_available = available
	tab_assist.disabled = not available
	tab_assist.focus_mode = Control.FOCUS_ALL if available else Control.FOCUS_NONE
	
	if not available:
		if _current_deck_index == SkillDatabase.CardType.ASSIST:
			close_all_decks(true)
		elif not (_deck_tween and _deck_tween.is_valid() and assist_deck.visible):
			_hide_deck_instant(SkillDatabase.CardType.ASSIST)
		else:
			_set_deck_children_visible(assist_deck, true)
		
		_update_tab_visual(_current_deck_index)

func slide_to_deck(deck_index: int, animate: bool) -> void:
	if _deck.is_empty() or deck_index < 0 or deck_index >=  _deck.size():
		return
	if deck_index == SkillDatabase.CardType.ASSIST and not _assist_available:
		return
	
	if _deck_tween and _deck_tween.is_valid():
		_deck_tween.kill()
	_release_deck_focus()
		
	var prev_index: int = _current_deck_index
	_current_deck_index =  deck_index
	_update_tab_visual(deck_index)
	
	var incoming: HBoxContainer = _deck[deck_index]
	var incoming_home: Vector2 = _deck_home_pos[deck_index]
	var incoming_hidden_y: float = _get_hidden_y(deck_index)
	
	if not animate or prev_index == deck_index or prev_index == -1:
		for i: int in range(_deck.size()):
			if i == deck_index:
				_deck[i].visible = true
				_deck[i].position = incoming_home
			else:
				_hide_deck_instant(i)
		_focus_first_card(incoming)
		return
			
	for i: int in range(_deck.size()):
		if i != deck_index and i != prev_index:
			_hide_deck_instant(i)
	
	var outgoing: HBoxContainer = _deck[prev_index]
	_deck_tween = create_tween()
	_deck_tween.tween_property(outgoing, "position:y", _get_hidden_y(prev_index), exit_duration).set_trans(Tween. TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	_deck_tween.tween_callback(func() -> void:
		_hide_deck_instant(prev_index)
		incoming.position = Vector2(incoming_home.x, incoming_hidden_y)
		incoming.visible = true
		_focus_first_card(incoming)
	)
	_deck_tween.tween_property(incoming, "position:y", incoming_home.y, enter_duration).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

func close_all_decks(animate:bool = true) -> void:
	if _deck_tween and _deck_tween.is_valid():
		_deck_tween.kill() 
	
	_release_deck_focus()
	
	var prev_index: int = _current_deck_index
	_current_deck_index = -1
	_update_tab_visual(-1)
	
	if not animate or prev_index < 0 or prev_index >= _deck.size() or not _deck[prev_index].visible:
		for i: int in range(_deck.size()):
			_hide_deck_instant(i)
		return
	
	for i: int in range(_deck.size()):
		if i != prev_index:
			_hide_deck_instant(i)
	
	var outgoing: HBoxContainer = _deck[prev_index]
	_deck_tween = create_tween()
	_deck_tween.tween_property(outgoing, "position:y", _get_hidden_y(prev_index), exit_duration).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	_deck_tween.tween_callback(func() -> void:
		_hide_deck_instant(prev_index)	
	)

# Card UI/UX INTERNAL HELPER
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

func _get_hidden_y(index: int) -> float:
	if card_viewport != null and card_viewport.size.y > 0.0:
		return maxf(card_viewport.size.y + 40.0, _deck_home_pos[index].y + 240.0)
	return _deck_home_pos[index].y + _slide_distance

func _set_deck_children_visible(deck: HBoxContainer, is_visible: bool) -> void:
	for child: Node in deck.get_children():
		if child is CanvasItem:
			(child as CanvasItem).visible = is_visible
 
func _hide_deck_instant(index: int) -> void:
	var deck: HBoxContainer = _deck[index]
	deck.visible = false
	deck.position = Vector2(_deck_home_pos[index].x, _get_hidden_y(index))

func _release_deck_focus() -> void:
	var focused: Control = get_viewport().gui_get_focus_owner()
	if focused == null:
		return
	for deck: HBoxContainer in _deck:
		if deck.is_ancestor_of(focused):
			focused.release_focus()
			return

# --- Everthing on Counterrr ---
func update_stats(stats: BattleStats) -> void:
	hp_bar.max_value = stats.max_hp
	hp_bar.value = stats.hp
	hp_label.text = "%d / %d HP" %[stats.hp, stats.max_hp]
	sp_bar.max_value = stats.max_sp
	sp_bar.value = stats.sp
	sp_label.text = "%d / %d SP" %[stats.sp, stats.max_sp]
	satisfaction_bar.max_value = stats.max_satisfaction
	satisfaction_bar.value = stats.satisfaction
	satisfaction_label.text = "%d" %stats.satisfaction
	turn_label.text = "TURN: %d / %d" %[stats.current_turn, stats.max_turn]

func set_last_flavor(flavor: String) -> void:
	last_flavor_label.text = "LAST FLAVOR: %s" %flavor 

func set_reaction(reaction: String) -> void:
	reaction_label.text = reaction

func set_finisher_enabled(enabled: bool) -> void:
	finisher_button.disabled = not enabled
	
func render_locks(locks: Array[Dictionary]) -> void:
	#create panel child for each craving so it can be dynamic 
	while craving_lock_row.get_child_count() < locks.size():
		var new_panel: PanelContainer = PanelContainer.new()
		var new_lbl: Label = Label.new()
		new_lbl.name = "LockLabel"
		new_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		new_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		new_panel.add_child(new_lbl)
		craving_lock_row.add_child(new_panel)
	
	for i: int in range(craving_lock_row.get_child_count()):
		var panel: Control = craving_lock_row.get_child(i) as Control
		if i >=  locks.size():
			panel.visible = false
			continue
		panel.visible = true
		var lock: Dictionary = locks[i]
		var tag: String = str(lock.get("tag", ""))
		var broken: bool = bool(lock.get("broken", false))
		
		var lbl: Label = panel.get_node("LockLabel") as Label
		for child: Node in panel.get_children():
			if child is Label:
				lbl = child as Label
				break
		
		if lbl == null:
			lbl = Label.new()
			lbl.name = "LockLabel"
			lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			panel.add_child(lbl)

		lbl.text = "✔ [%s]" % tag if broken else "[%s]" % tag

#customer collapsible info
func set_customer_info(char_name: String, char_desc: String) -> void:
	customer_name_label.text = char_name
	customer_desc_label.text = char_desc

func set_customer_info_open(open:bool, animate: bool = true) -> void:
	_is_info_open = open
	if _info_tween and _info_tween.is_valid():
		_info_tween.kill()
		
	if not animate:
		customer_info_panel.visible = open
		return
	if open:
		customer_info_panel.visible = true
		_info_tween = create_tween().set_ease(Tween.EASE_IN).set_ease(Tween.EASE_OUT)
	else:
		_info_tween = create_tween().set_ease(Tween.EASE_IN).set_ease(Tween.EASE_OUT)
		_info_tween.chain().tween_callback(func() -> void:
			if not _is_info_open:
				customer_info_panel.visible = false
		)
		
func toggle_customer_info() -> void:
	set_customer_info_open(not _is_info_open, true)

#ALL abt Customer Unique Sprites
func _build_portrait_map() -> void:
	_portrait_map.clear()
	for entry: CharacterPortraitSet in portrait_sets:
		if entry != null and entry.character_id != "":
			_portrait_map[entry.character_id] = entry

func _reset_portrait_transform() -> void:
	if _portrait_tween and _portrait_tween.is_valid():
		_portrait_tween.kill()
	customer_portrait.scale = Vector2.ONE
	if _has_portrait_base:
		customer_portrait.position.x = _portrait_base_x
		_has_portrait_base = false

func set_customer_character(char_id: String) -> void:
	_reset_portrait_transform()
	_active_portraits = _portrait_map.get(char_id, null) as CharacterPortraitSet

func set_customer_expression(expression: String) -> void:
	if _active_portraits == null:
		customer_portrait.texture_normal = null
		return
	
	var tex: Texture2D = _active_portraits.get_sprite(expression)
	customer_portrait.texture_normal = tex
	_reset_portrait_transform()
	if expression == "normal" or expression == "talking":
		return
	
	customer_portrait.pivot_offset = Vector2(customer_portrait.size.x * 0.5, customer_portrait.size.y)
	_portrait_tween = create_tween()
	
	match expression:
		"happy", "excited":
			var squash: Vector2 = Vector2(1.06, 0.93)
			customer_portrait.scale = squash
			_portrait_tween.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
			_portrait_tween.tween_property(customer_portrait, "scale", Vector2.ONE, 0.2)
		"negative":
			_portrait_base_x = customer_portrait.position.x
			_has_portrait_base = true
			_portrait_tween.tween_property(customer_portrait, "position:x", _portrait_base_x - 6.0, 0.4)
			_portrait_tween.tween_property(customer_portrait, "position:x", _portrait_base_x + 6.0, 0.4)
			_portrait_tween.tween_property(customer_portrait, "position:x", _portrait_base_x, 0.05)
			_portrait_tween.tween_callback(func() -> void: _has_portrait_base = false)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_deck = [technique_deck, basic_deck, assist_deck]
	_tabs = [tab_technique, tab_basic, tab_assist]
	
	_deck_home_pos = [
		technique_deck.position,
		basic_deck.position,
		assist_deck.position
	]
	
	if card_viewport.size.x > 0.0:
		_slide_distance = card_viewport.size.x + 40.0
	
	_build_portrait_map()
	customer_portrait.pressed.connect(func() -> void: custommer_pressed.emit())
	
	tab_technique.pressed.connect(func() -> void:  deck_switch_requested.emit(SkillDatabase.CardType.TECHNIQUE))
	tab_basic.pressed.connect(func() -> void:  deck_switch_requested.emit(SkillDatabase.CardType.BASIC))
	tab_assist.pressed.connect(func() -> void:  deck_switch_requested.emit(SkillDatabase.CardType.ASSIST))
	finisher_button.pressed.connect(func() -> void: finisher_pressed.emit())
	collapsible_button.pressed.connect(func() -> void: set_customer_info_open(false))
	
	close_all_decks()
