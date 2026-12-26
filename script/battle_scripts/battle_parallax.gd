extends Parallax2D
class_name BattleParallax

@export_group("Tilt")
@export var tilt_duration: float = 0.5
@export var bg_tilt_offset: Vector2 = Vector2(0.0, -24.0)
@export var customer_tilt_offset: Vector2 = Vector2(0.0, -60.0)
@export var counter_tilt_offset: Vector2 = Vector2(0.0, -100.0)
@export var customer_tilt_scale: Vector2 = Vector2(0.95, 0.95)
@export var counter_tilt_scale: Vector2 = Vector2(1.05, 1.05)

@onready var background_layer: Control = %BackgroundLayer
@onready var customer_area: Control = %CustomerArea
@onready var counter_layer: Control = %CounterLayer

var _rig_base: Vector2
var _bg_base: Vector2
var _customer_base: Vector2
var _counter_base: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_rig_base = position
	_bg_base = background_layer.position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
