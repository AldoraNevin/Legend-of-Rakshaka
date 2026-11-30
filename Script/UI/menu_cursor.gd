extends Node

func _ready() -> void:
	get_tree().node_added.connect(_on_node_added)
	if DisplayServer.get_name() == "headless":
		return
	var pointer := preload("res://Legend of Rakshaka/UI HUD/Candi/rakshaka_pointer.png")
	Input.set_custom_mouse_cursor(pointer, Input.CURSOR_ARROW, Vector2(1, 1))
	Input.set_custom_mouse_cursor(pointer, Input.CURSOR_POINTING_HAND, Vector2(1, 1))
	Input.set_custom_mouse_cursor(preload("res://Legend of Rakshaka/UI HUD/Candi/rakshaka_caret.png"), Input.CURSOR_IBEAM, Vector2(11, 15))


func _on_node_added(node: Node) -> void:
	if node is BaseButton:
		_attach_depth.call_deferred(weakref(node))

func _attach_depth(reference: WeakRef) -> void:
	var button := reference.get_ref() as BaseButton
	if is_instance_valid(button) and button.is_inside_tree() and not button.has_node("ButtonDepth"):
		var motion := preload("res://Script/UI/button_depth.gd").new()
		motion.name = "ButtonDepth"
		button.add_child(motion)
