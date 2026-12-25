extends Resource
class_name CharacterPortraitSet

@export var character_id: String = ""
@export var normal: Texture2D
@export var talking: Texture2D
@export var excited: Texture2D
@export var happy: Texture2D
@export var negative: Texture2D

func get_sprite(expression: String) -> Texture2D:
	var chosen: Texture2D = null
	match expression:
		"normal":
			chosen = normal
		"talking":
			chosen = talking
		"excited":
			chosen = excited if excited != null else happy
		"happy":
			chosen = happy
		"negative":
			chosen = negative
	
	if chosen != null:
		return chosen
	if normal != null:
		return normal
	return talking
