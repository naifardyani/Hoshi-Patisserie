extends Control
class_name CustomerView

@export_group("Customer walk animation")
@export var walk_distance: float = 420.0
@export var walk_in_duration: float = 0.55
@export var walk_out_duration: float = 0.55
@export var walk_steps: int = 4
@export var step_height: float = 14.0
@export var step_tilt_deg: float = 2.5

@onready var customer_portrait: TextureButton = %CustomerPortrait

var _home_pos: Vector2 = Vector2.ZERO
var _home_captured: bool = false
var _walk_tween: Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_capture_home()

func play_enter() -> void:
	await _play_walk(
		_home_pos.x - walk_distance,
		_home_pos.x,
		walk_in_duration,
		true
	)

func play_exit() -> void:
	await _play_walk(
		_home_pos.x,
		_home_pos.x + walk_distance,
		walk_out_duration,
		false
	)

func _capture_home() -> void:
	if not _home_captured:
		_home_pos = customer_portrait.position
		_home_captured = true
	customer_portrait.pivot_offset = Vector2(customer_portrait.size.x * 0.5, customer_portrait.size.y)

func _play_walk(start_x: float, end_x: float, duration: float, is_entering: bool) -> void:
	_capture_home()
	if _walk_tween and _walk_tween.is_valid():
		_walk_tween.kill()
	
	var apply_steps: Callable = func(t: float) -> void:
		var ease_t: float = (1.0 - pow(1.0 - t, 2.0)) if is_entering else (t*t)
		var step_phase: float = t * PI * walk_steps
		
		customer_portrait.position.x = lerpf(start_x, end_x, ease_t)
		customer_portrait.position.y = _home_pos.y - (absf(sin(step_phase)))
		customer_portrait.rotation_degrees = sin(step_phase) * step_tilt_deg
		customer_portrait.modulate.a = clampf(t / 0.4, 0.0, 1.0) if is_entering else clampf((1.0 - t) / 0.45, 0.0, 1.0)
		
	customer_portrait.visible = true
	apply_steps.call(0.0)
	
	var tw = create_tween()
	_walk_tween = tw
	tw.tween_method(apply_steps, 0.0, 1.0, duration)
	await tw.finished
	
	if _walk_tween == tw:
		customer_portrait.position = _home_pos
		customer_portrait.rotation_degrees = 0.0
		customer_portrait.modulate.a = 1.0 if is_entering else 0.0
		customer_portrait.visible = is_entering
		_walk_tween = null
	
