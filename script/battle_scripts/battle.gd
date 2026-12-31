extends Control

const DECK_COUNT: int = 3

@export var skill_card_scene: PackedScene
var stats : BattleStats
var queue : CustomerQueue
@onready var view : BattleView = %BattleView
@onready var parallax: BattleParallax = %ParallaxRig
@onready var customer_view: Control = %CustomerArea

var is_guarding: bool = false
var _guard_reduction: float = 0.0
var assist_used: bool = false
var one_more_used: bool = false
var active_deck_index: int = -1

var _day: int = 1
var is_player_turn: bool = true
var _battle_over: bool = false
var _is_serving: bool = false

var _current_char_id: String = "default_male"

var last_flavor:String = "NEUTRAL"
var craving_locks: Array[Dictionary] = [
	{"tag": "WARM", "broken": false},
	{"tag": "CRISP", "broken": false},
	{"tag": "FUDGY", "broken": false}
]

#take data skill from skill_database.gd
#[TESTING] technique can be get/all
var technique_skills: Array[Dictionary]
var basic_skills: Array[Dictionary] =  SkillDatabase.get_basic_actions()
var assist_skills: Array[Dictionary] =  SkillDatabase.get_assist_cards() 

#ALL ABT MAIN BATTLE LOGIC
func _start_battle() -> void:
	if stats == null:
		stats = BattleStats.new()
		add_child(stats)
	
	_day = GameManager.current_day
	technique_skills = _resolve_techniques_for_night()
	active_deck_index = -1
	view.populate_decks(technique_skills, basic_skills, assist_skills)
	view.close_all_decks()
	
	var night_data: Dictionary = NightDatabase.get_night(_day)
	stats.reset_night(int(night_data.get("turn_limit", 7)))
	
	#[TESTING] : sec param control how much cus that night, -1 to get all cus
	queue = CustomerQueue.new(NightDatabase.get_customer_for_battle(_day, -1))
	
	is_guarding = false
	one_more_used = false
	_guard_reduction = 0.0
	assist_used = false
	is_player_turn = true
	_battle_over = false
	_is_serving = false
	last_flavor = BattleConfig.NEUTRAL_FLAVOR
	
	_refresh_ui()
	_announce_customer()
	await customer_view.play_enter()

func _resolve_techniques_for_night() -> Array[Dictionary]:
	var all_skills: Array[Dictionary] = SkillDatabase.get_all_technique()
	
	if GameManager.all_skills_unlocked:
		return all_skills
	 
	#Testing Fallback if i direclty testing battle without morning prep
	if GameManager.selected_technique_ids.is_empty():
		return SkillDatabase.get_equipped_technique()
	
	var by_id: Dictionary ={}
	for skill: Dictionary in all_skills:
		by_id[str(skill.get("id"))] = skill
	
	var chosen: Array[Dictionary] = []
	for skill_id: String in GameManager.selected_technique_ids:
		if by_id.has(skill_id):
			chosen.append(by_id[skill_id] as Dictionary)
	
	return chosen if not chosen.is_empty() else SkillDatabase.get_equipped_technique()

func _use_technique(data: Dictionary) -> void:
	var cost: int = int(data.get("sp", 0))
	if not stats.spend_sp(cost):
		_react("no_sp")
		return
	
	_close_deck()
	var tag: String = str(data.get("tag", ""))
	
	#checking flavor clash -> penalty
	if SkillDatabase.is_flavor_clash(last_flavor, tag):
		stats.change_satisfaction(-BattleConfig.CLASH_SATISFACTION_PENALTY)
		stats.change_hp(-BattleConfig.CLASH_HP_PENALTY)
		last_flavor = BattleConfig. NEUTRAL_FLAVOR
		_refresh_ui()
		_react("clash")
		parallax.shake()
		if not _check_lose_condition():
			_end_player_turn()
		return
		
	# breaking craving lock
	last_flavor = tag
	var lock_index: int = queue.find_matching_lock(tag)
	if lock_index != -1:
		queue.break_lock(lock_index)
		stats.change_satisfaction(BattleConfig.LOCK_SATISFACTION_BONUS)
		_refresh_ui()
		if queue.all_lock_broken():
			_react("all_lock_broken")
			return
		if not one_more_used:
			one_more_used = true
			_react("lock_break")
			return
		_react("one_more_limit")
		_end_player_turn()
		return
		
	stats.change_satisfaction(BattleConfig.STACK_SATISFACTION_BONUS)
	_refresh_ui()
	_react("stack")
	_end_player_turn()
		
func _use_basic(data: Dictionary) -> void:
	var cost: int = int(data.get("sp", 0))
	if not stats.spend_sp(cost):
		_react("no_sp")
		return
	
	_close_deck()
	match str(data.get("id", "")):
		"add_sp":
			var sp_gain = int(data.get("effect_value", 0))
			stats.change_sp(sp_gain)
			_react("basic_sp")
		"guard":
			is_guarding =  true
			_guard_reduction = float(data.get("effect_value", 0))
			_react("basic_guard")
		"heal":
			var hp_gain = int(data.get("effect_value", 0))
			stats.change_hp(hp_gain)
			_react("basic_heal")
	
	_refresh_ui()
	_end_player_turn()
	
func _use_assist(data: Dictionary) -> void:
	if assist_used:
		_react("assist")
		return
	
	assist_used = true
	last_flavor = BattleConfig.NEUTRAL_FLAVOR
	_close_deck()
	_refresh_ui()
	_react("assist")
	
#AFTER THIS TO CONTROL MULTIPLE CUSTOMERS IN 1 NIGHT
func _on_finisher_pressed() -> void:
	if not is_player_turn or _battle_over or _is_serving or not queue.all_lock_broken():
		return
	
	_is_serving = true
	is_player_turn = false
	_close_deck()
	
	stats.change_satisfaction(stats.max_satisfaction)
	queue.mark_served()
	_refresh_ui()
	
	if queue.all_served():
		_battle_over = true
		_is_serving = false
		_set_message("WIN! ALL OUT SERVE")
	
	_react("served")
	await get_tree().create_timer(1.2).timeout
	if _battle_over:
		_is_serving = false
		return
		
	await customer_view.play_exit()
	await _next_customer()
	
func _next_customer() -> void:
	if not queue.advance():
		_battle_over = true
		_is_serving = false
		_refresh_ui()
		return
	
	stats.reset_satisfaction()
	last_flavor = BattleConfig.NEUTRAL_FLAVOR
	is_guarding = false
	_guard_reduction = 0.0
	one_more_used = false
	_is_serving = false
	is_player_turn = true
	
	_refresh_ui()
	await _announce_customer()
	await customer_view.play_enter()
	
func _announce_customer() -> void:
	var customer: Dictionary = queue.current()
	_current_char_id = str(customer.get("id",))
	
	view.set_customer_character(_current_char_id)
	view.set_customer_info(
		CustomerDatabase.get_display_name(_current_char_id),
		CustomerDatabase.get_display_desc(_current_char_id),
	)
	view.set_customer_info_open(true, true)
	_react("greeting")
	
func _react(event_key: String) -> void:
	view.set_reaction(CustomerDatabase.get_line(_current_char_id, event_key, _day))
	view.set_customer_expression(CustomerDatabase.get_expression(event_key))

#Customer turn [LATER ADD MORE CUS ATTACK]
func _end_player_turn() -> void:
	is_player_turn = false
	_refresh_ui()

	await get_tree().create_timer(0.8).timeout
	if _battle_over:
		return

	var dmg: int = BattleConfig.CUSTOMER_STRESS_HP
	if is_guarding:
		dmg = int(round(float(dmg) * (1.0 - _guard_reduction)))
		_react("turn_wait_guarded")
	else:
		_react("turn_wait")

	is_guarding = false
	_guard_reduction = 0.0
	stats.change_hp(-dmg)
	stats.advance_turn()
	_refresh_ui()
	
	if _check_lose_condition():
		return
	if _battle_over:
		return
	one_more_used = false
	is_player_turn = true
	_refresh_ui()

func _on_customer_clicked() -> void:
	if _is_serving:
		return
	view.toggle_customer_info()

func _check_lose_condition() -> bool:
	if stats.is_out_of_hp():
		_battle_over = true
		is_player_turn = false
		_refresh_ui()
		_set_message("YOU LOST COMPOSURE")
		return true
	if stats.is_out_of_turns():
		_battle_over = true
		is_player_turn = false
		_refresh_ui()
		_set_message("OUT OF TURNS")
		return true
	return false

#UI Battle Logic
func _refresh_ui() -> void:
	view.update_stats(stats)
	view.set_last_flavor(last_flavor)
	view.render_locks(queue.locks)
	view.set_assist_available(not assist_used)
	view.set_finisher_enabled(is_player_turn and not _battle_over and not _is_serving and queue.all_lock_broken())

func _set_message(text: String) -> void:
	print(text)
	view.set_reaction(text)

#ALL ABT CARDS BEHAVIOUR
func _on_card_activated(card: SkillCard) -> void:
	if not is_player_turn:
		return
	
	match card.card_type:
		SkillDatabase.CardType.TECHNIQUE:
			_use_technique(card.skill_data)
		SkillDatabase.CardType.BASIC:
			_use_basic(card.skill_data)
		SkillDatabase.CardType.ASSIST:
			_use_assist(card.skill_data)

func _switch_deck(target: int) -> void:
	if not is_player_turn or _battle_over or _is_serving:
		return
	if target == SkillDatabase.CardType.ASSIST and assist_used:
		return
	if target == active_deck_index:
		_close_deck()
		return
	var was_closed: bool = (active_deck_index == -1) 
	active_deck_index =  target
	view.slide_to_deck(active_deck_index, true)
	if was_closed:
		parallax.set_tilt(true)

func _get_available_decks() -> Array[int]:
	if assist_used:
		return [SkillDatabase.CardType.TECHNIQUE, SkillDatabase.CardType.BASIC]
	return [
		SkillDatabase.CardType.TECHNIQUE,
		SkillDatabase.CardType.ASSIST,
		SkillDatabase.CardType.BASIC,
	]

func _cycle_deck(step: int) -> void:
	if not is_player_turn or _battle_over or _is_serving:
		return
	var available: Array[int] = _get_available_decks()
	if active_deck_index == -1:
		_switch_deck(available[0] if step > 0 else available[available.size() - 1])
		return
	var cur_pos: int = available.find(active_deck_index)
	if cur_pos == -1:
		_switch_deck(available[0])
		return
	_switch_deck(available[posmod(cur_pos + step, available.size())])

func _close_deck() -> void:
	active_deck_index = -1
	view.close_all_decks()
	parallax.set_tilt(false)
	
func _unhandled_input(event: InputEvent) -> void:
	if not is_player_turn or _battle_over or _is_serving:
		return
	if active_deck_index != -1 and event.is_action_pressed("ui_cancel"):
		_close_deck()
		return
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_Q:
			_cycle_deck(1)
		elif event.keycode == KEY_E:
			_cycle_deck(-1)
	elif event is InputEventJoypadButton and event.pressed:
		if event.button_index == JOY_BUTTON_LEFT_SHOULDER:
			_cycle_deck(-1)
		elif event.button_index == JOY_BUTTON_RIGHT_SHOULDER:
			_cycle_deck(1)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	view.deck_switch_requested.connect(_switch_deck)
	view.card_activated.connect(_on_card_activated)
	view.finisher_pressed.connect(_on_finisher_pressed)
	view.custommer_pressed.connect(_on_customer_clicked)
	
	view. populate_decks(technique_skills, basic_skills, assist_skills)
	view.close_all_decks()
	
	_start_battle()
