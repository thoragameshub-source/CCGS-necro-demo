# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends "res://scripts/modal.gd"
## Deposito: escolhe uma peca por espaco; a criatura montada aparece ao lado em tempo real.

const CreatureView := preload("res://scripts/creature_view.gd")

const SLOTS := [
	{"key": "torso", "label": "TORSO", "opts": [["torso_remendado", "CORPO REMENDADO"], ["torso_reforcado", "CORPO REFORCADO"]]},
	{"key": "arms", "label": "BRACOS", "opts": [["arms_harpia", "GARRAS DE HARPIA"], ["arms_golem", "BRACOS DE GOLEM"]]},
	{"key": "legs", "label": "PERNAS", "opts": [["legs_golem", "PERNAS DE GOLEM"], ["", "SEM ARTE NA FATIA"]]},
	{"key": "head", "label": "CABECA", "opts": [["head_cerbero", "CRANIO DE CERBERO"], ["head_elmo_osso", "ELMO DE OSSO"]]},
	{"key": "spare", "label": "EXTRA", "opts": [["spare_asas_morcego", "ASAS DE MORCEGO"], ["spare_escamas_basilisco", "ESCAMAS DE BASILISCO"]]},
]
const CELL := 72
const STEP := 76
const GRID := Vector2(34, 84)

var start: Dictionary = {}     # slot -> nome da peca ja escolhida
var sel: Dictionary = {}
var col := 0
var row := 0
var grid: Node2D
var preview: Node2D
var info: Label

func _ready() -> void:
	setup("DEPOSITO - PECAS", Rect2(20, 44, 600, 280), "SETAS: MOVER  E: ESCOLHER  ENTER: CONFIRMAR  ESC: SAIR")
	for s in SLOTS:
		sel[s.key] = 0
		for i in 2:
			if s.opts[i][0] == start.get(s.key, ""):
				sel[s.key] = i
		add_child(Util.label(s.label, Vector2(GRID.x + SLOTS.find(s) * STEP, 70), Color("D8DEE9"), 8))
	grid = Node2D.new()
	add_child(grid)
	var fr := Util.sprite("ui_preview_frame_v01", Vector2(444, 84))
	add_child(fr)
	info = Util.label("", Vector2(34, 248), Color("E0B04C"), 8)
	add_child(info)
	_refresh()

func result() -> Dictionary:
	var r := {}
	for s in SLOTS:
		r[s.key] = s.opts[sel[s.key]][0]
	return r

func _refresh() -> void:
	for c in grid.get_children():
		c.queue_free()
	for ci in SLOTS.size():
		var s: Dictionary = SLOTS[ci]
		for ri in 2:
			var opt: Array = s.opts[ri]
			var tex := "ui_slot_part_empty_v01"
			if opt[0] == "":
				tex = "ui_slot_part_locked_v01"
			elif ci == col and ri == row:
				tex = "ui_slot_part_selected_v01"
			elif sel[s.key] == ri:
				tex = "ui_slot_part_filled_v01"
			var pos := GRID + Vector2(ci * STEP, 4 + ri * STEP)
			grid.add_child(nine(tex, Rect2(pos, Vector2(CELL, CELL)), 6))
			if opt[0] != "":
				grid.add_child(Util.sprite("spr_creature_%s_v01" % opt[0], pos + Vector2(4, 4)))
	info.text = "%s: %s" % [SLOTS[col].label, SLOTS[col].opts[row][1]]
	if preview:
		preview.queue_free()
	preview = CreatureView.new()
	preview.position = Vector2(524, 178)
	var cfg := result()
	cfg["rune"] = "basica"
	preview.build(cfg)
	add_child(preview)

func _choose(c: int, r: int) -> void:
	if SLOTS[c].opts[r][0] != "":
		sel[SLOTS[c].key] = r
	_refresh()

func _key(k: int) -> void:
	match k:
		KEY_LEFT, KEY_A: col = maxi(col - 1, 0)
		KEY_RIGHT, KEY_D: col = mini(col + 1, SLOTS.size() - 1)
		KEY_UP, KEY_W: row = 0
		KEY_DOWN, KEY_S: row = 1
		KEY_E, KEY_SPACE:
			_choose(col, row)
			return
		KEY_ENTER, KEY_KP_ENTER:
			closed.emit(result())
			return
	_refresh()

func _click(p: Vector2) -> void:
	for ci in SLOTS.size():
		for ri in 2:
			if Rect2(GRID + Vector2(ci * STEP, 4 + ri * STEP), Vector2(CELL, CELL)).has_point(p):
				col = ci
				row = ri
				_choose(ci, ri)
				return
