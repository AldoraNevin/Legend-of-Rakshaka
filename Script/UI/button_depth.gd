extends Node
## The lower bevel stays anchored as the face lifts and compresses.
@onready var button := get_parent() as BaseButton
var rest_scale: Vector2
var motion: Tween
var held := false

func _ready() -> void:
	rest_scale = button.scale
	button.mouse_entered.connect(_settle)
	button.mouse_exited.connect(_settle)
	button.focus_entered.connect(_settle)
	button.focus_exited.connect(_settle)
	button.button_down.connect(_press)
	button.button_up.connect(_release)
	button.visibility_changed.connect(_reset)

func _pose(depth: Vector2, duration: float) -> void:
	if motion:
		motion.kill()
	button.pivot_offset = Vector2(button.size.x * 0.5, button.size.y)
	motion = create_tween().set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	motion.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	motion.tween_property(button, "scale", rest_scale * depth, duration)

func _settle() -> void:
	if held:
		return
	var raised := not button.disabled and (button.is_hovered() or button.has_focus())
	_pose(Vector2(1.015, 1.05) if raised else Vector2.ONE, 0.11)

func _press() -> void:
	held = true
	_pose(Vector2(0.975, 0.89), 0.065)

func _release() -> void:
	held = false
	if button.is_visible_in_tree():
		# Even a very quick click shows the bottom of the stroke.
		button.scale = rest_scale * Vector2(0.975, 0.89)
		_settle()

func _reset() -> void:
	if motion:
		motion.kill()
	held = false
	button.scale = rest_scale
