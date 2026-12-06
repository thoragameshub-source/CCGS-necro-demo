# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel (hit-stop, shake, flash) dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends Node2D
## Patio navegavel: goblin 4 direcoes, estacoes na disposicao do concept do patio (A4-29),
## luz em camadas. E ou clique usam a estacao; so a Arena abre a luta, as outras mostram
## o estado ativo da arte (fora do escopo da fatia).

const Util := preload("res://scripts/util.gd")
const CreatureView := preload("res://scripts/creature_view.gd")

signal enter_arena
signal station_used(id: String)

const SPEED := 110.0
const WALK_BOX := Rect2(30, 118, 580, 220)
const USE_SECS := 2.5
const RADIO_LINE := "Bom dia, equipe! Hoje a arena abre cedo."

# Posicoes vindas do concept do patio (concept_v01.png de A4-29), na escala de 640x360.
# feet = base central do sprite; solid = pegada que bloqueia o goblin; click = area clicavel;
# approach = ponto de chegada quando o clique vem de longe.
var STATIONS := [
	{"id": "terminal", "name": "TERMINAL", "tex": "spr_station_terminal_idle_v01", "fw": 80, "h": 120, "fps": 2.0,
		"active": "spr_station_terminal_active_v01", "afw": 80, "feet": Vector2(62, 160),
		"solid": Rect2(32, 136, 60, 24), "click": Rect2(25, 44, 74, 116), "approach": Vector2(62, 178)},
	{"id": "resur", "name": "RESSURREICAO", "tex": "spr_station_ressurreicao_idle_v01", "fw": 120, "h": 160, "fps": 2.0,
		"active": "spr_station_ressurreicao_active_v01", "afw": 120, "feet": Vector2(165, 187),
		"solid": Rect2(120, 161, 90, 26), "click": Rect2(115, 87, 100, 100), "approach": Vector2(165, 205)},
	{"id": "bench", "name": "JUNCAO", "tex": "spr_station_juncao_idle_v01", "fw": 120, "h": 120, "fps": 2.0,
		"active": "spr_station_juncao_active_v01", "afw": 120, "feet": Vector2(97, 336),
		"solid": Rect2(42, 310, 110, 26), "click": Rect2(37, 262, 120, 74), "approach": Vector2(168, 330)},
	{"id": "depot", "name": "DEPOSITO", "tex": "spr_station_crate_closed_v01", "fw": 80, "h": 80, "fps": 1.0,
		"active": "spr_station_crate_open_v01", "afw": 80, "feet": Vector2(564, 214),
		"solid": Rect2(536, 194, 56, 20), "click": Rect2(540, 145, 64, 69), "approach": Vector2(564, 232)},
	{"id": "arena", "name": "ARENA", "tex": "spr_estacao_arena_base_v01", "fw": 72, "h": 72, "fps": 1.0,
		"active": "", "afw": 72, "feet": Vector2(582, 333),
		"solid": Rect2(552, 309, 60, 24), "click": Rect2(546, 263, 72, 70), "approach": Vector2(536, 326)},
]

var main: Node
var active: bool = true
var gob: Sprite2D
var gnode: Node2D
var gpos := Vector2(330, 304)
var dir := "south"
var moving := false
var target: Variant = null
var pending: Variant = null
var auto_dir := Vector2.ZERO
var _t := 0.0
var _prompt: Label
var _caption: Label
var _marker: Sprite2D
var _caption_end := 0
var _props: Node2D
var _disp := {}      # "bench" / "resur" -> CreatureView exibida sobre a estacao

func _ready() -> void:
	add_child(Util.sprite("bg_patio_vazio_v02"))
	add_child(Util.strip("spr_prop_radio_talk_v01", 48, 6.0, Vector2(132, 40)))
	var props := Node2D.new()
	props.y_sort_enabled = true
	add_child(props)
	_props = props
	for st in STATIONS:
		var n := Node2D.new()
		n.position = st.feet
		var sp := Util.strip(st.tex, st.fw, st.fps, Vector2(-st.fw / 2.0, -st.h))
		n.add_child(sp)
		props.add_child(n)
		st["sprite"] = sp
	gob = Util.sprite("spr_goblin_idle_south_v01", Vector2(-24, -45))
	var g := Node2D.new()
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
	_prompt = Util.label("", Vector2(0, 0), Color("E0B04C"), 8, HORIZONTAL_ALIGNMENT_CENTER, 140)
	_prompt.visible = false
	add_child(_prompt)
	var bar := ColorRect.new()
	bar.color = Color("14131A")
	bar.position = Vector2(0, 336)
	bar.size = Vector2(640, 24)
	add_child(bar)
	add_child(Util.label("RADIO COACH", Vector2(34, 340), Color("E0B04C"), 8))
	_caption = Util.label(RADIO_LINE, Vector2(34, 350), Color("D8DEE9"), 8)
	add_child(_caption)
	add_child(Util.label("WASD/SETAS OU CLIQUE: ANDAR   E OU CLIQUE NA ESTACAO: USAR", Vector2(330, 345), Color("9AA3B5"), 8))

# ---- estacoes ----
func _station_at(p: Vector2) -> Variant:
	for st in STATIONS:
		if st.click.has_point(p):
			return st
	return null

func _near(st: Dictionary) -> bool:
	return st.solid.grow(22).has_point(gpos)

func _nearest_near() -> Variant:
	var best: Variant = null
	var bd := 1e9
	for st in STATIONS:
		if _near(st):
			var d: float = gpos.distance_to(st.feet)
			if d < bd:
				bd = d
				best = st
	return best

func _use(st: Dictionary) -> void:
	pending = null
	if st.id == "arena":
		enter_arena.emit()
		return
	station_used.emit(st.id)

func _station(id: String) -> Dictionary:
	for st in STATIONS:
		if st.id == id:
			return st
	return {}

## Mostra o estado ativo da arte da estacao por USE_SECS.
func play_active(id: String) -> void:
	var st := _station(id)
	if st.is_empty() or st.active == "":
		return
	var sp: Sprite2D = st.sprite
	sp.texture = Util.tex(st.active)
	sp.hframes = int(sp.texture.get_width() / st.afw)
	sp.fps = 8.0
	get_tree().create_timer(USE_SECS).timeout.connect(func() -> void:
		sp.texture = Util.tex(st.tex)
		sp.hframes = int(sp.texture.get_width() / st.fw)
		sp.fps = st.fps)

## Corpo montado sobre a bancada (inerte) ou criatura viva sobre a mesa da Ressurreicao.
func show_body(where: String, cfg: Dictionary, inert: bool) -> void:
	hide_body(where)
	var c := CreatureView.new()
	c.position = Vector2(97, 306) if where == "bench" else Vector2(165, 130)
	c.scale = Vector2(0.6, 0.6)
	c.z_index = 1
	c.build(cfg)
	c.set_inert(inert)
	_props.add_child(c)
	_disp[where] = c

func hide_body(where: String) -> void:
	if _disp.has(where) and is_instance_valid(_disp[where]):
		_disp[where].queue_free()
	_disp.erase(where)

func show_displays(on: bool) -> void:
	for k in _disp:
		if is_instance_valid(_disp[k]):
			_disp[k].visible = on

func clear_displays() -> void:
	hide_body("bench")
	hide_body("resur")

func say(txt: String) -> void:
	_caption.text = txt.to_upper()
	_caption_end = Time.get_ticks_msec() + int(USE_SECS * 1000.0)

# ---- entrada ----
func _unhandled_input(ev: InputEvent) -> void:
	if not active:
		return
	if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
		var p: Vector2 = make_input_local(ev).position
		var st: Variant = _station_at(p)
		if st != null:
			if _near(st):
				_use(st)
				return
			pending = st
			target = st.approach
			_marker.position = st.approach - Vector2(12, 12)
			_marker.visible = true
			return
		pending = null
		target = Vector2(clampf(p.x, WALK_BOX.position.x, WALK_BOX.end.x), clampf(p.y, WALK_BOX.position.y, WALK_BOX.end.y))
		_marker.position = target - Vector2(12, 12)
		_marker.visible = true
	elif ev is InputEventKey and ev.pressed and not ev.echo and ev.keycode == KEY_E:
		var n: Variant = _nearest_near()
		if n != null:
			_use(n)

func _blocked(p: Vector2) -> bool:
	var foot := Rect2(p - Vector2(7, 5), Vector2(14, 6))
	for st in STATIONS:
		if st.solid.intersects(foot):
			return true
	return not WALK_BOX.grow(2).encloses(foot)

func _process(delta: float) -> void:
	_t += delta
	if _caption_end > 0 and Time.get_ticks_msec() > _caption_end:
		_caption.text = RADIO_LINE.to_upper()
		_caption_end = 0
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
		pending = null
		_marker.visible = false
	elif target != null:
		var d: Vector2 = target - gpos
		if d.length() < 3.0:
			target = null
			_marker.visible = false
			if pending != null and active and _near(pending):
				_use(pending)
			pending = null
		else:
			v = d
	moving = v != Vector2.ZERO
	if moving:
		v = v.normalized()
		var step := v * SPEED * delta
		var before := gpos
		if not _blocked(gpos + Vector2(step.x, 0)):
			gpos.x += step.x
		if not _blocked(gpos + Vector2(0, step.y)):
			gpos.y += step.y
		if target != null and before.distance_to(gpos) < 0.01:
			target = null          # preso contra um obstaculo: desiste do alvo
			pending = null
			_marker.visible = false
		if absf(v.x) > absf(v.y):
			dir = "east" if v.x > 0 else "west"
		else:
			dir = "south" if v.y > 0 else "north"
	gnode.position = Vector2(roundf(gpos.x), roundf(gpos.y))
	# os arquivos east/west da arte estao trocados (east aparece virado para a esquerda)
	var file_dir: String = {"east": "west", "west": "east", "north": "north", "south": "south"}[dir]
	if moving:
		gob.texture = Util.tex("spr_goblin_walk_%s_v01" % file_dir)
		gob.hframes = 4
		gob.frame = int(_t * 8.0) % 4
	else:
		gob.texture = Util.tex("spr_goblin_idle_%s_v01" % file_dir)
		gob.hframes = 1
		gob.frame = 0
	var near: Variant = _nearest_near() if active else null
	_prompt.visible = near != null
	if near != null:
		_prompt.text = "E: %s" % near.name
		_prompt.position = Vector2(near.feet.x - 70, maxf(near.click.position.y - 10, 44.0))
