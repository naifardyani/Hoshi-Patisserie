extends Node

const MAIN_MENU_SCENE: String = "res://scene/main_menu.tscn"
const MORNING_SCENE: String ="res://scene/morning.tscn"
const AFTERNOON_SCENE: String ="res://scene/afternoon.tscn"
const NIGHT_SCENE: String ="res://scene/battle.tscn"

const MAX_DAYS: int = 7

var current_day: int = 1
var max_skill_slots: int = BattleConfig.MAX_TECHNIQUE_NORMAL
var all_skills_unlocked: bool = false
var selected_technique_ids: Array[String] = []
var equipped_assist_id: String 

func _start_new_game() -> void:
	current_day = 1
	max_skill_slots = BattleConfig.MAX_TECHNIQUE_NORMAL
	all_skills_unlocked = false
	selected_technique_ids.clear()
	equipped_assist_id = ""
	go_to_morning()
	
func _change_scene(path: String) -> void:
	get_tree().call_deferred("change_scene_to_file", path)

func go_to_main_menu() -> void:
	_change_scene(MAIN_MENU_SCENE)
	
func go_to_morning() -> void:
	_change_scene(MORNING_SCENE)

func go_to_afternoon() -> void:
	_change_scene(AFTERNOON_SCENE)

func go_to_night() -> void:
	_change_scene(NIGHT_SCENE)
	
func advance_after_night() -> void:
	if current_day >= 	MAX_DAYS:
		go_to_main_menu() #LATER CHANGE IT TO ENDING SCENE
		return
	current_day += 1
	equipped_assist_id = ""
	go_to_morning()
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
