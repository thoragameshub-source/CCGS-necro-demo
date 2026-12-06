# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel (hit-stop, shake, flash) dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends Node2D
## Fluxo Patio -> Arena -> Resultado -> Patio, shake, hit-stop e captura de screenshots.
## Captura: godot --path . -- --start=patio|arena|fight --cap=1.0,3.0 --out=<pasta> --prefix=nome [--walk=east] [--quit]

const Util := preload("res://scripts/util.gd")
const Patio := preload("res://scripts/patio.gd")
const Arena := preload("res://scripts/arena.gd")
const ModalParts := preload("res://scripts/modal_parts.gd")
const ModalRunes := preload("res://scripts/modal_runes.gd")
const ModalTerminal := preload("res://scripts/modal_terminal.gd")

const DEFAULT_PARTS := {"torso": "torso_remendado", "arms": "arms_harpia", "legs": "legs_golem", "head": "head_cerbero", "spare": "spare_asas_morcego"}

var world: Node2D
var patio: Node2D
var arena: Node2D
var fade: ColorRect
var _shake_amt := 0
var _shake_end := 0
var _shake_len := 1
var _stops := 0
var _busy := false
var ui_layer: CanvasLayer
var parts: Dictionary = DEFAULT_PARTS.duplicate()
var body_ready := false
var rune := ""          # vazio = ainda sem runa
var modal: Node = null

func _ready() -> void:
	world = Node2D.new()
	add_child(world)
	patio = Patio.new()
	patio.main = self
	patio.enter_arena.connect(open_arena)
	patio.station_used.connect(_on_station)
	world.add_child(patio)
	var hud := CanvasLayer.new()
	hud.layer = 5
	add_child(hud)
	var top := Util.sprite("ui_hud_top_v01")
	hud.add_child(top)
	hud.add_child(Util.sprite("ico_ui_coin_12_v01", Vector2(8, 8)))
	hud.add_child(Util.label("VERBA 100", Vector2(24, 10), Color("D8DEE9"), 8))
	hud.add_child(Util.label("DIA 1 - RODADA 1/5", Vector2(118, 10), Color("D8DEE9"), 8))
	hud.add_child(Util.label("COTA 0/5  META +30", Vector2(118, 22), Color("9AA3B5"), 8))
	hud.add_child(Util.label("A EMPRESA CONFIA NOS SEUS RESULTADOS.", Vector2(306, 10), Color("D8DEE9"), 8))
	ui_layer = CanvasLayer.new()
	ui_layer.layer = 6
	add_child(ui_layer)
	var fl := CanvasLayer.new()
	fl.layer = 10
	add_child(fl)
	fade = ColorRect.new()
	fade.color = Color(0, 0, 0, 0)
	fade.size = Vector2(640, 360)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fl.add_child(fade)
	_cli()

func _process(_d: float) -> void:
	var now := Time.get_ticks_msec()
	if now < _shake_end:
		var k := float(_shake_end - now) / float(_shake_len)
		var a := maxi(1, int(round(_shake_amt * k)))
		world.position = Vector2(randi_range(-a, a), randi_range(-a, a))
	else:
		world.position = Vector2.ZERO

func shake(amount: int, dur: float) -> void:
	_shake_amt = amount
	_shake_len = int(dur * 1000.0)
	_shake_end = Time.get_ticks_msec() + _shake_len

func hitstop(sec: float) -> void:
	_stops += 1
	Engine.time_scale = 0.02
	await get_tree().create_timer(sec, true, false, true).timeout
	_stops -= 1
	if _stops <= 0:
		Engine.time_scale = 1.0

func _fade(to: float, dur: float = 0.25) -> void:
	var tw := create_tween()
	tw.tween_property(fade, "color:a", to, dur)
	await tw.finished

func open_arena() -> void:
	if _busy:
		return
	_busy = true
	patio.active = false
	await _fade(1.0)
	patio.show_displays(false)
	arena = Arena.new()
	arena.main = self
	arena.cfg = _creature_cfg()
	arena.closed.connect(close_arena)
	world.add_child(arena)
	await _fade(0.0)
	_busy = false

func close_arena() -> void:
	if _busy:
		return
	_busy = true
	await _fade(1.0)
	if arena.state == "result":
		_recolher()
	else:
		patio.show_displays(true)
	arena.queue_free()
	patio.active = true
	await _fade(0.0)
	_busy = false

# ---- estacoes ----
func _creature_cfg() -> Dictionary:
	if rune == "":
		return {}
	var c := parts.duplicate()
	c["rune"] = rune
	return c

## Depois da luta o corpo/criatura e recolhido (GDD: so o estoque persiste).
func _recolher() -> void:
	body_ready = false
	rune = ""
	patio.clear_displays()

func _open_modal(m: Node) -> void:
	patio.active = false
	modal = m
	ui_layer.add_child(m)

func _close_modal() -> void:
	if modal:
		modal.queue_free()
		modal = null
	patio.active = true

func _on_station(id: String) -> void:
	match id:
		"depot":
			var m := ModalParts.new()
			m.start = parts
			m.closed.connect(func(r: Variant) -> void:
				_close_modal()
				if r != null:
					parts = r
					body_ready = false
					rune = ""
					patio.clear_displays()
					patio.play_active("depot")
					patio.say("PECAS SEPARADAS. LEVE-AS A JUNCAO."))
			_open_modal(m)
		"bench":
			patio.play_active("bench")
			patio.say("JUNCAO: MONTANDO O CORPO...")
			await get_tree().create_timer(patio.USE_SECS).timeout
			body_ready = true
			rune = ""
			patio.show_body("bench", parts.merged({"rune": "basica"}), true)
			patio.hide_body("resur")
			patio.say("CORPO MONTADO. LEVE-O A RESSURREICAO.")
		"resur":
			if not body_ready:
				patio.say("MONTE UM CORPO NA JUNCAO PRIMEIRO.")
				return
			var m := ModalRunes.new()
			m.body_cfg = parts
			m.closed.connect(func(r: Variant) -> void:
				_close_modal()
				if r != null:
					_reanimar(r))
			_open_modal(m)
		"terminal":
			patio.play_active("terminal")
			var m := ModalTerminal.new()
			m.closed.connect(func(_r: Variant) -> void: _close_modal())
			_open_modal(m)

func _reanimar(r: String) -> void:
	patio.play_active("resur")
	patio.say("RESSURREICAO: RUNA %s..." % r.to_upper())
	patio.hide_body("bench")
	await get_tree().create_timer(patio.USE_SECS).timeout
	rune = r
	body_ready = false
	patio.show_body("resur", _creature_cfg(), false)
	shake(2, 0.25)
	patio.say("CRIATURA PRONTA. VA PARA A ARENA.")

# ---- linha de comando / evidencia ----
func _arg(name: String, def: String = "") -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--%s=" % name):
			return a.substr(name.length() + 3)
		if a == "--%s" % name:
			return "1"
	return def

func _cli() -> void:
	var start := _arg("start")
	var walk := _arg("walk")
	if walk == "east":
		patio.auto_dir = Vector2(1, 0)
	elif walk == "west":
		patio.auto_dir = Vector2(-1, 0)
	elif walk == "north":
		patio.auto_dir = Vector2(0, -1)
	if start == "arena" or start == "fight":
		patio.active = false
		arena = Arena.new()
		arena.main = self
		arena.closed.connect(close_arena)
		world.add_child(arena)
		if start == "fight":
			get_tree().create_timer(0.5).timeout.connect(arena.run_fight)
	var wf := _arg("walkfor")
	if wf != "":
		get_tree().create_timer(float(wf)).timeout.connect(func() -> void: patio.auto_dir = Vector2.ZERO)
	var keys := _arg("keys")
	if keys != "":
		for k in keys.split(","):
			_press(k)
	var caps := _arg("cap")
	if caps != "":
		_capture(caps.split(","), _arg("out", "."), _arg("prefix", "shot"))

func _capture(times: PackedStringArray, out: String, prefix: String) -> void:
	var elapsed := 0.0
	for ts in times:
		var t := float(ts)
		await get_tree().create_timer(t - elapsed, true, false, true).timeout
		elapsed = t
		var img := get_viewport().get_texture().get_image()
		var path := "%s/%s_%s.png" % [out, prefix, ts]
		img.save_png(path)
		print("shot ", path, " ", img.get_size())
	if _arg("quit") != "":
		get_tree().quit()

## --keys=E@3.0,ESC@9.0 : injeta teclas no tempo dado (para testar o fluxo real).
func _press(spec: String) -> void:
	var parts := spec.split("@")
	await get_tree().create_timer(float(parts[1]), true, false, true).timeout
	var ev: InputEvent
	if parts[0].begins_with("CLICK_"):
		var c := parts[0].split("_")
		var m := InputEventMouseButton.new()
		m.button_index = MOUSE_BUTTON_LEFT
		m.pressed = true
		# push_input usa coordenadas da janela (1280x720), nao do jogo (640x360)
		m.position = Vector2(float(c[1]), float(c[2])) * Vector2(get_window().size) / Vector2(640, 360)
		ev = m
	else:
		var k := InputEventKey.new()
		k.keycode = KEY_ESCAPE if parts[0] == "ESC" else OS.find_keycode_from_string(parts[0])
		k.pressed = true
		ev = k
	print("input ", parts[0], " @", parts[1], " patio.active=", patio.active, " arena=", is_instance_valid(arena) and not arena.is_queued_for_deletion(), " gob=", patio.gpos)
	get_viewport().push_input(ev)
