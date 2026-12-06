# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends Node2D
## Barra de vida da UI aprovada: moldura 160x16, cap de 17 px e preenchimento de ate 140 px.

const Util := preload("res://scripts/util.gd")

var value: float = 1.0:
	set(v):
		value = v
		_apply()
var _cap: Sprite2D
var _fill: Sprite2D

func setup(fill_name: String) -> void:
	add_child(Util.sprite("ui_hp_frame_v01"))
	_cap = Util.sprite(fill_name)
	_cap.region_enabled = true
	_cap.region_rect = Rect2(0, 0, 17, 16)
	add_child(_cap)
	_fill = Util.sprite(fill_name, Vector2(17, 0))
	_fill.region_enabled = true
	add_child(_fill)
	_apply()

func _apply() -> void:
	if _fill == null:
		return
	var w := int(round(140.0 * clampf(value, 0.0, 1.0)))
	_fill.visible = w > 0
	_fill.region_rect = Rect2(17, 0, maxi(w, 1), 16)

func tween_to(v: float, dur: float = 0.25) -> void:
	var tw := create_tween()
	tw.tween_property(self, "value", v, dur).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
