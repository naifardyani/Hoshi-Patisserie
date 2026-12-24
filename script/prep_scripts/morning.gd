extends Node

@onready var day_label: Label = %DayLabel
@onready var news_label: Label = %NewsLabel
@onready var hint_tags_label: Label = %HintTagsLabel
@onready var slot_count_label: Label = %SlotCountLabel
@onready var skill_grid: GridContainer = %SkillGrid
@onready var next_button: Button = %NextButton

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
	
func _spawn_skill_button() -> void:
	for child: Node in skill_grid.get_children():
		child.queue_free()
		
	for skill: Dictionary in all_techniques:
		var skill_id: String = str(skill.get("id"))
		var skill_name: String = str(skill.get("name", skill_id))
		var skill_tag: String = str(skill.get("tag"))
		
		var btn: Button = Button.new()
		btn.text = "%s\n%s" % [skill_name, skill_tag]
		btn.toggle_mode = true
		btn.focu_mode = Control.FOCUS_ALL
		
		if GameManager.selected_technique_ids.has(skill_id) and _selected_ids.size() < _required_slots:
			btn.set_pressed_no_signal(true)
			_selected_ids.append(skill_id)
			
		skill_grid.add_child(btn)
		
	if skill_grid.get_child_count() > 0:
		(skill_grid.get_child(0) as Control).call_deferred("grab_focus")
		
func _on_skill_toogled(is_on: bool, btn: Button, skill_id: String) -> void:
	if is_on:
		if _selected_ids.size() >= _required_slots:
			btn.set_pressed_no_signal(false)
			return
		if not _selected_ids.has(skill_id):
			_selected_ids.append(skill_id)
		else:
			_selected_ids.erase(skill_id)

func _refresh_status() -> void:
	GameManager.selected_technique_ids =_selected_ids.duplicate()
	GameManager.go_to_afternoon()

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
	
	_spawn_skill_button()
	_refresh_status()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
