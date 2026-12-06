# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel (hit-stop, shake, flash) dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends Node2D
## Patio navegavel: goblin 4 direcoes, estacoes animadas, luz em camadas. E na Arena abre a luta.

const Util := preload("res://scripts/util.gd")

signal enter_arena

const SPEED := 110.0
const WALK_BOX := Rect2(20, 150, 600, 180)
# pegadas das estacoes no build 4 (x, y, w, h)
const SOLIDS := [
	Rect2(48, 250, 80, 66),     # deposito
	Rect2(110, 148, 120, 80),   # juncao
	Rect2(250, 150, 120, 110),  # ressurreicao
	Rect2(388, 160, 80, 70),    # terminal
	Rect2(480, 210, 98, 70),    # arena (reduzida)
]
const ARENA_BOX := Rect2(466, 196, 126, 98)

var main: Node
var active: bool = true
var gob: Sprite2D
var gnode: Node2D
var gpos := Vector2(330, 304)
var dir := "south"
var moving := false
var target: Variant = null
var auto_dir := Vector2.ZERO
var _t := 0.0
var _prompt: Label
var _caption: Label
var _marker: Sprite2D

func _ready() -> void:
	add_child(Util.sprite("bg_patio_vazio_v02"))
	add_child(Util.strip("spr_prop_radio_talk_v01", 48, 6.0, Vector2(20, 54)))
	var props := Node2D.new()
	props.y_sort_enabled = true
	add_child(props)
	_station(props, "spr_station_juncao_idle_v01", 120, 120, 2.0, Vector2(170, 228))
	_station(props, "spr_station_ressurreicao_idle_v01", 120, 160, 2.0, Vector2(310, 260))
	_station(props, "spr_station_terminal_idle_v01", 80, 120, 2.0, Vector2(428, 230))
	var arena := Node2D.new()
	arena.position = Vector2(529, 294)
	var asp := Util.sprite("spr_estacao_arena_base_v01", Vector2(-36, -72))
	arena.add_child(asp)
	props.add_child(arena)
	var crate := Node2D.new()
	crate.position = Vector2(88, 316)
	crate.add_child(Util.sprite("spr_station_crate_closed_v01", Vector2(-40, -80)))
	props.add_child(crate)
	gob = Util.sprite("spr_goblin_idle_south_v01", Vector2(-24, -45))
	var g := Node2D.new()
	g.name = "Goblin"
	g.add_child(gob)
	props.add_child(g)
	g.position = gpos
	gnode = g
	# luz em camadas
	var beams := Util.sprite("fx_luz_patio_feixes_v01")
	beams.region_enabled = true
	beams.region_rect = Rect2(0, 0, 640, 360)
	add_child(beams)
	var tw := create_tween().set_loops()
	tw.tween_property(beams, "modulate:a", 0.75, 2.2).set_trans(Tween.TRANS_SINE)
	tw.tween_property(beams, "modulate:a", 1.0, 2.2).set_trans(Tween.TRANS_SINE)
	add_child(Util.sprite("fx_luz_patio_vinheta_v01"))
	_marker = Util.strip("fx_move_target_v01", 24, 8.0)
	_marker.visible = false
	add_child(_marker)
	_prompt = Util.label("E: ARENA", Vector2(466, 180), Color("E0B04C"), 8, HORIZONTAL_ALIGNMENT_CENTER, 126)
	_prompt.visible = false
	add_child(_prompt)
	var bar := ColorRect.new()
	bar.color = Color("14131A")
	bar.position = Vector2(0, 336)
	bar.size = Vector2(640, 24)
	add_child(bar)
	add_child(Util.label("RADIO COACH", Vector2(34, 340), Color("E0B04C"), 8))
	_caption = Util.label("Bom dia, equipe! Hoje a arena abre cedo.", Vector2(34, 350), Color("D8DEE9"), 8)
	add_child(_caption)
	add_child(Util.label("WASD/SETAS OU CLIQUE: ANDAR   E: USAR", Vector2(300, 345), Color("9AA3B5"), 8))

func _station(parent: Node2D, tex_name: String, fw: int, h: int, fps: float, feet: Vector2) -> void:
	var n := Node2D.new()
	n.position = feet
	n.add_child(Util.strip(tex_name, fw, fps, Vector2(-fw / 2.0, -h)))
	parent.add_child(n)

func _unhandled_input(ev: InputEvent) -> void:
	if not active:
		return
	if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
		var p: Vector2 = make_input_local(ev).position
		if ARENA_BOX.has_point(p) and _near_arena():
			enter_arena.emit()
			return
		target = Vector2(clampf(p.x, WALK_BOX.position.x, WALK_BOX.end.x), clampf(p.y, WALK_BOX.position.y, WALK_BOX.end.y))
		_marker.position = target - Vector2(12, 12)
		_marker.visible = true
	elif ev is InputEventKey and ev.pressed and not ev.echo and ev.keycode == KEY_E and _near_arena():
		enter_arena.emit()

func _near_arena() -> bool:
	var r := ARENA_BOX.grow(14)
	return r.has_point(gpos)

func _blocked(p: Vector2) -> bool:
	var foot := Rect2(p - Vector2(7, 5), Vector2(14, 6))
	for r in SOLIDS:
		if r.intersects(foot):
			return true
	return not WALK_BOX.grow(2).encloses(foot)

func _process(delta: float) -> void:
	_t += delta
	var v := auto_dir
	if active:
		if Input.is_physical_key_pressed(KEY_A) or Input.is_physical_key_pressed(KEY_LEFT):
			v.x -= 1
		if Input.is_physical_key_pressed(KEY_D) or Input.is_physical_key_pressed(KEY_RIGHT):
			v.x += 1
		if Input.is_physical_key_pressed(KEY_W) or Input.is_physical_key_pressed(KEY_UP):
			v.y -= 1
		if Input.is_physical_key_pressed(KEY_S) or Input.is_physical_key_pressed(KEY_DOWN):
			v.y += 1
	if v != Vector2.ZERO:
		target = null
		_marker.visible = false
	elif target != null:
		var d: Vector2 = target - gpos
		if d.length() < 3.0:
			target = null
			_marker.visible = false
		else:
			v = d
	moving = v != Vector2.ZERO
	if moving:
		v = v.normalized()
		var step := v * SPEED * delta
		if not _blocked(gpos + Vector2(step.x, 0)):
			gpos.x += step.x
		if not _blocked(gpos + Vector2(0, step.y)):
			gpos.y += step.y
		if absf(v.x) > absf(v.y):
			dir = "east" if v.x > 0 else "west"
		else:
			dir = "south" if v.y > 0 else "north"
	gnode.position = Vector2(roundf(gpos.x), roundf(gpos.y))
	if moving:
		gob.texture = Util.tex("spr_goblin_walk_%s_v01" % dir)
		gob.hframes = 4
		gob.frame = int(_t * 8.0) % 4
	else:
		gob.texture = Util.tex("spr_goblin_idle_%s_v01" % dir)
		gob.hframes = 1
		gob.frame = 0
	_prompt.visible = active and _near_arena()
