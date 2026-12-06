# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel (hit-stop, shake, flash) dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends Node2D
## Arena de 1 rodada, luta roteirizada e deterministica (valores fixos de config.js do build 4).
## Mostra os 4 gatilhos de runa na mesma luta so para avaliar os VFX.

const Util := preload("res://scripts/util.gd")
const CreatureView := preload("res://scripts/creature_view.gd")
const EnemyView := preload("res://scripts/enemy_view.gd")
const HpBar := preload("res://scripts/hp_bar.gd")

signal closed

const CR_POS := Vector2(250, 238)
const CR_MAX := 56.0
const CR_DMG := 12
const ENEMIES := [
	{"kind": "cacador", "hp": 30, "dmg": 13, "res": 0},
	{"kind": "arqueiro", "hp": 20, "dmg": 18, "res": 0},
	{"kind": "brutamontes", "hp": 50, "dmg": 9, "res": 2},
]

var main: Node
var cfg: Dictionary = {}     # criatura montada nas estacoes; vazio = criatura padrao
var state: String = "wait"      # wait | fight | result
var creature: Node2D
var light: Sprite2D
var enemies: Array = []
var cr_bar: Node2D
var cr_hp: float = CR_MAX
var fx_layer: Node2D
var ui: Node2D
var prompt: Label
var title: Label

func _ready() -> void:
	var dim := ColorRect.new()
	dim.color = Color(0.06, 0.05, 0.08, 0.93)
	dim.size = Vector2(640, 360)
	add_child(dim)
	add_child(Util.sprite("bg_arena_base_v01", Vector2(160, 44)))
	light = Util.sprite("bg_arena_light_wait_v01", Vector2(160, 44))
	add_child(light)
	var actors := Node2D.new()
	actors.y_sort_enabled = true
	add_child(actors)
	creature = CreatureView.new()
	creature.position = CR_POS
	creature.build(cfg if not cfg.is_empty() else {"torso": "torso_reforcado", "arms": "arms_golem", "legs": "legs_golem", "head": "head_cerbero", "spare": "spare_asas_morcego", "rune": "fogo"})
	actors.add_child(creature)
	for i in ENEMIES.size():
		var e := {"hp": float(ENEMIES[i].hp), "max": float(ENEMIES[i].hp), "alive": true, "data": ENEMIES[i]}
		var v := EnemyView.new()
		v.position = _enemy_pos(i)
		v.setup(ENEMIES[i].kind)
		actors.add_child(v)
		e.view = v
		var b := HpBar.new()
		b.position = Vector2(430, 56 + i * 20)
		b.setup("ui_hp_fill_enemy_v01")
		add_child(b)
		e.bar = b
		enemies.append(e)
	fx_layer = Node2D.new()
	add_child(fx_layer)
	ui = Node2D.new()
	add_child(ui)
	cr_bar = HpBar.new()
	cr_bar.position = Vector2(50, 56)
	cr_bar.setup("ui_hp_fill_creature_v01")
	ui.add_child(cr_bar)
	title = Util.label("ARENA - RODADA 1 DE 5", Vector2(50, 40), Color("E0B04C"), 12)
	ui.add_child(title)
	prompt = Util.label("E: SOLTAR A CRIATURA     ESC: SAIR", Vector2(120, 306), Color("D8DEE9"), 8, HORIZONTAL_ALIGNMENT_CENTER, 400)
	ui.add_child(prompt)
	ui.add_child(Util.label("ONDA: CACADOR, ARQUEIRO, BRUTAMONTES", Vector2(120, 290), Color("9AA3B5"), 8, HORIZONTAL_ALIGNMENT_CENTER, 400))

func _enemy_pos(i: int) -> Vector2:
	return Vector2(340 + i * 45, 238 - (i % 2) * 12)

func _unhandled_input(ev: InputEvent) -> void:
	if ev is InputEventKey and ev.pressed and not ev.echo:
		if ev.keycode == KEY_E or ev.keycode == KEY_ENTER:
			if state == "wait":
				run_fight()
			elif state == "result":
				closed.emit()
		elif ev.keycode == KEY_ESCAPE and state != "fight":
			closed.emit()

func _wait(sec: float) -> void:
	await get_tree().create_timer(sec).timeout

# ---- efeitos ----
func _fx(tex_name: String, fw: int, fps: float, pos: Vector2) -> void:
	var s := Util.strip(tex_name, fw, fps, pos)
	s.set_process(false)
	fx_layer.add_child(s)
	var n: int = s.hframes
	var tw := create_tween()
	tw.tween_method(func(v: float) -> void: s.frame = mini(int(v), n - 1), 0.0, float(n), n / fps)
	tw.tween_callback(s.queue_free)

func _float(txt: String, pos: Vector2, col: Color) -> void:
	var l := Util.label(txt, pos - Vector2(40, 0), col, 12, HORIZONTAL_ALIGNMENT_CENTER, 80)
	fx_layer.add_child(l)
	var tw := create_tween().set_parallel(true)
	tw.tween_property(l, "position:y", l.position.y - 18, 0.7).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tw.tween_property(l, "modulate:a", 0.0, 0.3).set_delay(0.5)
	tw.chain().tween_callback(l.queue_free)

func _trigger_fx(kind: String, pos: Vector2) -> void:
	_fx("fx_trigger_%s_v01" % kind, 64, 10.0, pos + Vector2(-32, -62))

func _hit_fx(pos: Vector2) -> void:
	_fx("fx_hit_flash_v01", 32, 20.0, pos + Vector2(-16, -40))

func _first_alive() -> int:
	for i in enemies.size():
		if enemies[i].alive:
			return i
	return -1

# ---- luta ----
func _damage_enemy(i: int, dmg: int, crit: bool = false) -> void:
	var e: Dictionary = enemies[i]
	var v: Node2D = e.view
	var pos := _enemy_pos(i)
	_hit_fx(pos)
	e.hp = maxf(0.0, e.hp - dmg)
	e.bar.tween_to(e.hp / e.max, 0.25)
	_float("-%d" % dmg, pos + Vector2(0, -52), Color("E0B04C") if not crit else Color("F2F2F2"))
	main.hitstop(0.12 if crit else 0.07)
	main.shake(4 if crit else 2, 0.2)
	if e.hp <= 0.0:
		e.alive = false
		v.flash(0.18)
		v.play("death", 8.0, false)
		var tw := create_tween()
		tw.tween_interval(0.9)
		tw.tween_property(v, "modulate:a", 0.0, 0.4)
	else:
		v.flash()
		v.play("hit", 10.0, false)
		v.finished.connect(func(_a: String) -> void: if e.alive: v.play("idle", 6.0, true), CONNECT_ONE_SHOT)
		var kb := create_tween()
		kb.tween_property(v, "position:x", pos.x + 5, 0.05)
		kb.tween_property(v, "position:x", pos.x, 0.15)

func _damage_creature(dmg: int, col: Color = Color("D96B6B")) -> void:
	cr_hp = maxf(0.0, cr_hp - dmg)
	cr_bar.tween_to(cr_hp / CR_MAX, 0.25)
	creature.play("hurt")
	creature.flash()
	_hit_fx(CR_POS + Vector2(0, -10))
	_float("-%d" % dmg, CR_POS + Vector2(0, -66), col)
	main.hitstop(0.06)
	main.shake(2, 0.18)

func run_fight() -> void:
	state = "fight"
	prompt.visible = false
	light.texture = Util.tex("bg_arena_light_fight_v01")
	await _wait(0.3)
	# gatilho Fogo no inicio da luta
	_trigger_fx("fogo", _enemy_pos(0))
	await _wait(0.25)
	_damage_enemy(0, 8)
	await _wait(0.4)
	var turn := 0
	var healed := false
	while _first_alive() >= 0 and cr_hp > 0.0:
		turn += 1
		var ti := _first_alive()
		var e: Dictionary = enemies[ti]
		var crit := turn == 2
		creature.play("attack")
		await _wait(creature.IMPACT_T)
		var dmg: int = maxi(1, (20 if crit else CR_DMG) - int(e.data.res))
		if crit:
			_trigger_fx("instavel", CR_POS)
			_float("INSTAVEL", CR_POS + Vector2(0, -70), Color("F2F2F2"))
		_damage_enemy(ti, dmg, crit)
		await _wait(0.3)
		if not e.alive:
			continue
		if turn % 3 == 0:
			# gatilho Gelo: o inimigo nao contra-ataca
			_trigger_fx("gelo", _enemy_pos(ti))
			_float("CONGELADO", _enemy_pos(ti) + Vector2(0, -56), Color("8FD3E8"))
			await _wait(0.45)
			continue
		var ev: Node2D = e.view
		ev.play("attack", 10.0, false)
		var home := _enemy_pos(ti)
		var lunge := create_tween()
		lunge.tween_interval(0.08)
		lunge.tween_property(ev, "position:x", home.x - 14, 0.06)
		lunge.tween_property(ev, "position:x", home.x, 0.15)
		await _wait(0.15)
		_damage_creature(int(e.data.dmg))
		ev.finished.connect(func(_a: String) -> void: ev.play("idle", 6.0, true), CONNECT_ONE_SHOT)
		await _wait(0.35)
		if not healed and cr_hp > 0.0 and cr_hp / CR_MAX < 0.3:
			healed = true
			_trigger_fx("sombra_cura", CR_POS)
			await _wait(0.25)
			cr_hp += 25.0
			cr_bar.tween_to(cr_hp / CR_MAX, 0.5)
			_float("+25", CR_POS + Vector2(0, -66), Color("7FD38A"))
			await _wait(0.5)
	state = "result"
	var win := cr_hp > 0.0
	light.texture = Util.tex("bg_arena_light_result_v01")
	if not win:
		creature.play("death")
	await _wait(0.4)
	var icon := Util.sprite("ui_result_win_v01" if win else "ui_result_lose_v01", Vector2(320, 102))
	icon.centered = true
	ui.add_child(icon)
	icon.scale = Vector2(0.01, 0.01)
	var tw := create_tween()
	tw.tween_property(icon, "scale", Vector2(1, 1), 0.25).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	ui.add_child(Util.label("VITORIA" if win else "A CRIATURA SE PERDEU", Vector2(120, 140), Color("E0B04C"), 12, HORIZONTAL_ALIGNMENT_CENTER, 400))
	ui.add_child(Util.label("ABATES: 3   RETORNO: +45", Vector2(120, 158), Color("D8DEE9"), 8, HORIZONTAL_ALIGNMENT_CENTER, 400))
	prompt.text = "E: CONTINUAR"
	prompt.visible = true
