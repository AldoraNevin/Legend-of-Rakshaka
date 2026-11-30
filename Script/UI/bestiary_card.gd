@tool
extends Button
## NameLabel.text and Portrait.texture are the authored identity of this entry.
@export var boss_border := false
@export var entity_id := ""
@export var region := "Nusantara"
@export var category := ""
@export_multiline var description := ""
@export_multiline var history := ""
@export_multiline var attack_pattern := ""
@export_multiline var tactics := ""
@export var hp := 0
@export var attack := 0

func get_entry() -> Dictionary:
	return {"entity_id": entity_id, "name": $NameLabel.text, "portrait": $Portrait.texture,
		"region": region, "category": category, "description": description,
		"history": history, "attack_pattern": attack_pattern, "tactics": tactics,
		"hp": hp, "attack": attack, "is_unlocked": true}

func configure(entry: Dictionary, portrait: Texture2D, show_identity: bool = false) -> void:
	var unlocked: bool = entry.get("is_unlocked", false) or show_identity
	$Portrait.texture = portrait
	$NameLabel.text = str(entry.get("name", "")) if unlocked else "???"
	accessibility_name = str(entry.get("name", "")) if unlocked else "Belum ditemukan"
	tooltip_text = ""


func _ready() -> void:
	if not boss_border:
		theme = preload("res://Legend of Rakshaka/UI HUD/Candi/manuscript_theme.tres")
		theme_type_variation = &"IndexCard"
		for state in ["normal", "hover", "pressed", "hover_pressed", "focus"]:
			remove_theme_stylebox_override(state)
		return
	var page := preload("res://Legend of Rakshaka/UI HUD/Candi/manuscript_theme.tres")
	for state in ["normal", "hover", "pressed", "hover_pressed"]:
		var mount := page.get_stylebox(state, "IndexCard").duplicate() as StyleBoxTexture
		mount.modulate_color = Color("#ffc477") if state == "normal" else Color("#ffd18c")
		add_theme_stylebox_override(state, mount)
	add_theme_stylebox_override("focus", page.get_stylebox("focus", "IndexCard"))
	$NameLabel.add_theme_color_override("font_color", Color("#422007"))
