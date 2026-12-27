extends Control

@onready var start_button: TextureButton = %StartButton
@onready var quit_button: TextureButton = %QuitButton

func _on_start_pressed() -> void:
	start_button.disabled = true
	GameManager._start_new_game()
	
func _on_quit_pressed() -> void:
	get_tree().quit()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_button.pressed.connect(_on_start_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	start_button.grab_focus()
