extends Control

@onready var day_label: Label = %DayLabel
@onready var news_label: Label = %NewsLabel
@onready var hint_tags_label: Label = %HintTagsLabel
@onready var slot_count_label: Label = %SlotCountLabel
@onready var skill_grid: GridContainer = %SkillGrid
@onready var next_button: Button = %NextButton
@onready var selected_deck: HBoxContainer = %SelectedDeck

@export var skill_card_scene: PackedScene
var _card_nodes: Dictionary = {}
var _card_order: Dictionary = {}

var all_techniques: Array[Dictionary]
var _selected_ids: Array[String]
var _required_slots: int = BattleConfig.MAX_TECHNIQUE_NORMAL

func _build_tonight_hint_tags() -> String:
	var tags: Array[String] = []
	for customer: Dictionary in NightDatabase.get_customer(GameManager.current_day):
		for tag: Variant in customer.get("locks", []):
			var tag_str: String = str(tag)
			if not tags.has(tag_str):
				tags.append(tag_str)
		
	return "Rumored cravings this night are: " + ", ".join(tags)
	
func _spawn_skill_cards() -> void:
	for child: Node in skill_grid.get_children():
		child.queue_free()
	for child: Node in selected_deck.get_children():
		child.queue_free()
	_card_nodes.clear()
	_card_order.clear()
	_selected_ids.clear()
		
	for i: int in range(all_techniques.size()):
		var skill: Dictionary = all_techniques[i]
		var skill_id: String = str(skill.get("id"))
		var card: SkillCard = skill_card_scene.instantiate() as SkillCard
		skill_grid.add_child(card)
		card.setup(skill, true, SkillDatabase.CardType.TECHNIQUE)
		
		card.card_activated.connect(_on_card_activated)
		card.card_focused.connect(_on_card_focused)
		_card_nodes[skill_id] = card
		_card_order[skill_id] = i
		
	_refresh_card_visuals()
		
	if _selected_ids.size() >= _required_slots:
		next_button.call_deferred("grab_focus")
	elif skill_grid.get_child_count() > 0:
		(skill_grid.get_child(0) as Control).call_deferred("grab_focus")

func _equip_cards(card: SkillCard, skill_id: String) -> void:
	if _selected_ids.size() >= _required_slots:
		return
	
	var old_index: int = card.get_index()
	if card.has_focus():
		card.release_focus()
	
	if not _selected_ids.has(skill_id):
		_selected_ids.append(skill_id)
	card.reparent(selected_deck, false)
	
	_refresh_card_visuals()
	_refresh_status()
	print("[EQUIPPED] ids=", _selected_ids, " | slot=", slot_count_label.text)
	
	if _selected_ids.size() >= _required_slots:
		next_button.call_deferred("grab_focus")
	else:
		_focus_after_move(skill_grid, old_index, next_button)

func _unequip_card(card: SkillCard, skill_id: String) -> void:
	var old_index: int = card.get_index()
	if card.has_focus():
		card.release_focus()
	
	_selected_ids.erase(skill_id)
	card.reparent(skill_grid, false)
	
	_refresh_status()
	_refresh_card_visuals()
	
	_restore_grid_order(card, skill_id)
	_focus_after_move(selected_deck, old_index, card)

func _restore_grid_order(card: SkillCard, skill_id: String) -> void:
	var target_order: int = int(_card_order.get(skill_id, 0))
	var insert_index: int = 0
	for child: Node in skill_grid.get_children():
		if child == card:
			continue
		var other_card: SkillCard = child as SkillCard
		if other_card == null:
			continue
		var other_id: String = str(other_card.skill_data.get("id"))
		if int(_card_order.get(other_id, 0)) < target_order:
			insert_index += 1
	
	skill_grid.move_child(card, insert_index)

func _on_card_activated(card: SkillCard) -> void:
	var skill_id: String = str(card.skill_data.get("id"))
	print("[CLICK] id= ", skill_id, " | parent= ", card.get_parent().name, " | ids= ", _selected_ids)
	if card.get_parent() == selected_deck:
		_unequip_card(card, skill_id)
	else: 
		_equip_cards(card, skill_id)

func _on_card_focused(card: SkillCard) -> void:
	var data: Dictionary = card.skill_data
	news_label.text = "%s %s (-%d SP) \n %s" % [
		str(data.get("name")),
		str(data.get("tag")),
		int(data.get("sp", 0)),
		str(data.get("desc"))
	]

func _focus_after_move(container: Control, preferred_index: int, fallback: Control) -> void:
	if container.get_child_count() > 0:
		var safe_idx: int = mini(preferred_index, container.get_child_count() - 1)
		var target: Control = container.get_child(safe_idx) as Control
		if target != null:
			target.call_deferred("grab_focus")
			return
	
	if fallback != null:
		fallback.call_deferred("grab_focus")
	

func _refresh_status() -> void:
	slot_count_label.text = "Selected: %d / %d" % [_selected_ids.size(), _required_slots]
	next_button.disabled = (_selected_ids.size() < _required_slots)
	
func _refresh_card_visuals() -> void:
	var is_full: bool = (_selected_ids.size() >= _required_slots)
	for skill_id: String in _card_nodes:
		var card:SkillCard = _card_nodes[skill_id]
		if _selected_ids.has(skill_id):
			card.modulate = Color.WHITE
		elif is_full:
			card.modulate = Color(0.45, 0.45, 0.45, 0.85)
		else:
			card.modulate = Color(0.75, 0.75, 0.75, 0.95)

func _on_next_pressed() -> void:
	GameManager.selected_technique_ids = _selected_ids.duplicate()
	GameManager.go_to_afternoon()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	next_button.pressed.connect(_on_next_pressed)
	
	all_techniques = SkillDatabase.get_all_technique()
	_required_slots = mini(GameManager.max_skill_slots, all_techniques.size())
	
	day_label.text = "DAY %d / %d | MORNING PREP" % [GameManager.current_day, GameManager.MAX_DAYS]
	news_label.text = "Lorem ipsum" #FILL IT LATER
	hint_tags_label.text = _build_tonight_hint_tags()
	
	_spawn_skill_cards()
	_refresh_status()
