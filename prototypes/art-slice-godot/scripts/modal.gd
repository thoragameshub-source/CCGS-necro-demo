# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends Node2D
## Base dos paineis das estacoes: fundo escuro, moldura aprovada, titulo, dica, Esc fecha.

const Util := preload("res://scripts/util.gd")

signal closed(result: Variant)

var _born := 0

func _enter_tree() -> void:
	_born = Time.get_ticks_msec()

func setup(title: String, rect: Rect2, hint: String) -> void:
	var dim := ColorRect.new()
	dim.color = Color(0.03, 0.03, 0.05, 0.72)
	dim.size = Vector2(640, 360)
	add_child(dim)
	add_child(nine("ui_panel_solid_v01", rect))
	add_child(Util.label(title, rect.position + Vector2(14, 10), Color("E0B04C"), 12))
	add_child(Util.label(hint, Vector2(rect.position.x + 14, rect.end.y - 18), Color("9AA3B5"), 8))

static func nine(tex_name: String, rect: Rect2, m: int = 8) -> NinePatchRect:
	var n := NinePatchRect.new()
	n.texture = Util.tex(tex_name)
	n.patch_margin_left = m
	n.patch_margin_right = m
	n.patch_margin_top = m
	n.patch_margin_bottom = m
	n.position = rect.position
	n.size = rect.size
	return n

func _unhandled_input(ev: InputEvent) -> void:
	if Time.get_ticks_msec() - _born < 250:
		return     # ignora o proprio E que abriu o painel
	if ev is InputEventKey and ev.pressed and not ev.echo:
		get_viewport().set_input_as_handled()
		if ev.keycode == KEY_ESCAPE:
			closed.emit(null)
		else:
			_key(ev.keycode)
	elif ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
		get_viewport().set_input_as_handled()
		_click(make_input_local(ev).position)

func _key(_k: int) -> void:
	pass

func _click(_p: Vector2) -> void:
	pass
