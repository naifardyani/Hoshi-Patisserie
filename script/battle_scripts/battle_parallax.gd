extends Parallax2D
class_name BattleParallax

@export_group("Camera Tilt")
@export var tilt_duration: float = 0.5
@export var bg_tilt_offset: Vector2 = Vector2(0.0, -24.0)
@export var customer_tilt_offset: Vector2 = Vector2(0.0, -60.0)
@export var counter_tilt_offset: Vector2 = Vector2(0.0, -100.0)
@export var customer_tilt_scale: Vector2 = Vector2(0.95, 0.95)
@export var counter_tilt_scale: Vector2 = Vector2(1.05, 1.05)

@export_group("Mouse Micro_Parallax")
@export var enable_mouse_parallax: bool = true
@export var bg_mouse_range: float = 8.0
@export var customer_mouse_range: float = 15.0
@export var counter_mouse_range: float = 20.0
@export var mouse_smooth: float = 5.0

@export_group("TESTING PARALLAX")
@export var enable_test_keys: bool = true

@onready var background_layer: Control = %BackgroundLayer
@onready var customer_area: Control = %CustomerArea
@onready var counter_layer: Control = %CounterLayer

var _rig_base: Vector2
var _bg_base: Vector2
var _customer_base: Vector2
var _counter_base: Vector2

var _tilt_weight: float = 0.0
var _mouse_offset: Vector2 = Vector2.ZERO
var _tilt_tween: Tween
var _shake_tween: Tween
var _is_tilted: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_rig_base = position
	_bg_base = background_layer.position
	_customer_base = customer_area.position
	_counter_base = counter_layer.position
	
	var center: Vector2 = get_viewport_rect().size * 0.5
	customer_area.pivot_offset = customer_area.size * 0.5 if customer_area.size != Vector2.ZERO else center
	counter_layer.pivot_offset = counter_layer.size * 0.5 if counter_layer.size != Vector2.ZERO else center

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var target_mouse := Vector2.ZERO
	if enable_mouse_parallax:
		var vp_size: Vector2 = get_viewport_rect().size
		if vp_size.x > 0.0 and vp_size.y > 0.0:
			var raw: Vector2 = (get_viewport().get_mouse_position() / vp_size - Vector2(0.5, 0.5)) * 0.2
			target_mouse = -Vector2(clamp(raw.x, -1.0, 1.0), clampf(raw.y, -1.0, 1.0))
	
	_mouse_offset = _mouse_offset.lerp(target_mouse, clamp(delta * mouse_smooth, 0.0, 1.0))
	
	background_layer.position = _bg_base +  (bg_tilt_offset * _tilt_weight) + (_mouse_offset * bg_mouse_range)
	customer_area.position = _customer_base + (customer_tilt_offset * _tilt_weight) + (_mouse_offset * bg_mouse_range)
	counter_layer.position = _customer_base + (customer_tilt_offset * _tilt_weight) + (_mouse_offset * bg_mouse_range)
	
	customer_area.scale = Vector2.ONE.lerp(customer_tilt_scale, _tilt_weight)
	counter_layer.scale = Vector2.ONE.lerp(customer_tilt_scale, _tilt_weight)

func set_tilt(look_down: bool) -> void:
	_is_tilted = look_down
	if _tilt_tween and _tilt_tween.is_valid():
		_tilt_tween.kill()
	var target: float = 1.0 if look_down else 0.0
	_tilt_tween = create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	_tilt_tween.tween_property(self, "_tilt_weight", target, tilt_duration)

func shake(strength: float = 10.0, duration: float = 0.25) -> void:
	if _shake_tween and _shake_tween.is_valid():
		_shake_tween.kill()
	_shake_tween = create_tween()
	var steps: int = 5
	var step_time: float = duration / float(steps)
	for i: int in range(steps - 1):
		var offset := Vector2(randf_range(-strength, strength), randf_range(-strength, strength))
		_shake_tween.tween_property(self, "position", _rig_base + offset, step_time)
	_shake_tween.tween_property(self, "position", _rig_base, step_time)
	
func _unhandled_input(event: InputEvent) -> void:
	if not enable_test_keys:
		return
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_T:
			set_tilt(not _is_tilted)
		elif event.keycode == KEY_G:
			shake()
