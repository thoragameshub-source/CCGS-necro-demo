# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends "res://scripts/modal.gd"
## Ressurreicao: escolhe a runa do peito; a criatura com a runa aparece ao lado.

const CreatureView := preload("res://scripts/creature_view.gd")

const RUNES := [
	{"key": "basica", "name": "RUNA BASICA", "desc": "RETORNO NORMAL (1,0X)"},
	{"key": "instavel", "name": "RUNA INSTAVEL", "desc": "DANO VARIA DE 0,4X A 1,8X"},
	{"key": "fogo", "name": "RUNA DE FOGO", "desc": "QUEIMA O 1O INIMIGO NO INICIO"},
]

var body_cfg: Dictionary = {}
var idx := 0
var grid: Node2D
var preview: Node2D
var info: Label
var desc: Label

func _ready() -> void:
	setup("RESSURREICAO - RUNA", Rect2(20, 44, 600, 280), "SETAS: MOVER  E OU ENTER: CONFIRMAR  ESC: SAIR")
	grid = Node2D.new()
	add_child(grid)
	add_child(Util.sprite("ui_preview_frame_v01", Vector2(444, 84)))
	info = Util.label("", Vector2(34, 200), Color("E0B04C"), 12)
	add_child(info)
	desc = Util.label("", Vector2(34, 222), Color("D8DEE9"), 8)
	add_child(desc)
	_refresh()

func _refresh() -> void:
	for c in grid.get_children():
		c.queue_free()
	for i in RUNES.size():
		var pos := Vector2(34 + i * 130, 84)
		grid.add_child(nine("ui_slot_part_selected_v01" if i == idx else "ui_slot_part_filled_v01", Rect2(pos, Vector2(112, 100)), 6))
		var s := Util.sprite("spr_creature_rune_%s_v01" % RUNES[i].key, pos + Vector2(32, 26))
		s.region_enabled = true
		s.region_rect = Rect2(0, 0, 16, 16)
		s.scale = Vector2(3, 3)
		grid.add_child(s)
	info.text = RUNES[idx].name
	desc.text = RUNES[idx].desc
	if preview:
		preview.queue_free()
	preview = CreatureView.new()
	preview.position = Vector2(524, 178)
	var cfg := body_cfg.duplicate()
	cfg["rune"] = RUNES[idx].key
	preview.build(cfg)
	add_child(preview)

func _key(k: int) -> void:
	match k:
		KEY_LEFT, KEY_A: idx = maxi(idx - 1, 0)
		KEY_RIGHT, KEY_D: idx = mini(idx + 1, RUNES.size() - 1)
		KEY_E, KEY_ENTER, KEY_KP_ENTER, KEY_SPACE:
			closed.emit(RUNES[idx].key)
			return
	_refresh()

func _click(p: Vector2) -> void:
	for i in RUNES.size():
		if Rect2(34 + i * 130, 84, 112, 100).has_point(p):
			idx = i
			_refresh()
			return
