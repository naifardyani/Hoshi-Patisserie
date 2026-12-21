class_name SkillCard
extends Button

signal card_focused(card: SkillCard)
signal card_unfocused(card: SkillCard)
signal card_activated(card: SkillCard)

@onready var card_vbox: VBoxContainer = find_child("CardVBox", true, false)
@onready var tag_header: PanelContainer = find_child("TagHeader", true, false)
@onready var tag_label: Label = find_child("TagLabel", true, false)
@onready var card_title_label: Label = find_child("CardTitleLabel", true, false)
@onready var card_icon: TextureRect = find_child("CardIcon", true, false)
@onready var cost_badge: Label = find_child("Cost", true, false)

var skill_data: Dictionary = {}
var is_technique: bool = true
var _scale_tween: Tween

func _animate_scale(target_scale: float) -> void:
	if _scale_tween and _scale_tween.is_valid():
		_scale_tween.kill()
	_scale_tween = create_tween().set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_scale_tween.tween_property(self, "scale", Vector2.ONE * target_scale, 0.15)

func _on_mouse_entered() -> void:
	grab_focus()
	
func _on_focus_entered() -> void:
	_animate_scale(1.16)
	z_index = 4
	card_focused.emit(self)
	
func _on_focus_excited() -> void:
	_animate_scale(1.0)
	z_index = 0
	card_unfocused.emit(self)

func _on_pressed() -> void:
	card_activated.emit(self)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	focus_mode = Control.FOCUS_ALL
	if card_vbox != null:
		card_vbox.mouse_filter = Control.MOUSE_FILTER_IGNORE
		
	var card_size: Vector2 = Vector2(145, 195)
	size_flags_vertical = Control.SIZE_SHRINK_END
	pivot_offset = Vector2(card_size.x / 2.0, card_size.y)
		
	mouse_entered.connect(_on_mouse_entered)
	focus_entered.connect(_on_focus_entered)
	focus_exited.connect(_on_focus_excited)
	pressed.connect(_on_pressed)

func setup(data: Dictionary, technique: bool) -> void:
	skill_data = data
	is_technique = technique
	
	card_title_label.text = str(data.get("name", ""))
	
	tag_header.visible = is_technique
	if is_technique:
		var tag: String = data.get("tag", "")
		tag_label.text = "[%s]" % tag
		tag_header.self_modulate = SkillDatabase.FLAVORS_COLORS.get(tag, Color.WHITE_SMOKE)
		cost_badge.text = "-%d SP" % int(data.get("sp", 0))
	else:
		cost_badge.text = str(data.get("badge", ""))
