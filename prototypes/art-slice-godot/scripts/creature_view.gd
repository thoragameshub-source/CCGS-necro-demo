# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas (Node2D + AnimationPlayer) dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends Node2D
## Criatura montada por pecas rigidas de 64x64. Origem do no = pes. Cada peca e um no-pivo
## (posicao = pivo) com o Sprite2D deslocado, para a rotacao girar no ponto certo.
## Skeleton2D nao entra: as pecas sao sprites rigidos, sem malha para deformar.

const Util := preload("res://scripts/util.gd")

const ORG := Vector2(-32, -62)            # origem da imagem 64x64 em relacao aos pes
const IMPACT_T := 0.22                    # instante do golpe na animacao "attack"
const PIVOTS := {
	"spare": Vector2(26, 30),             # asas: raiz nas costas
	"legs": Vector2(32, 40),
	"torso": Vector2(32, 56),             # base do torso, para a respiracao
	"arms": Vector2(32, 22),              # ombros
	"head": Vector2(26, 36),              # pescoco
}

# desloca cada peca para a silhueta abrir: cabeca sobe, bracos avancam, pernas descem, asas recuam
const OFFSETS := {
	"spare": Vector2(-10, -9),
	"legs": Vector2(1, 16),
	"torso": Vector2(-3, -10),
	"arms": Vector2(15, -3),
	"head": Vector2(5, -20),
}
const BODY_SCALE := 0.75

var body: Node2D
var player: AnimationPlayer
var rune: Sprite2D
var mat: ShaderMaterial
var _base: Dictionary = {}

## cfg: torso, arms, legs, head, spare (nomes sem prefixo) e rune (basica|fogo|instavel).
func build(cfg: Dictionary) -> void:
	mat = Util.flash_material()
	var shadow := Polygon2D.new()
	var pts := PackedVector2Array()
	for i in 20:
		var a := TAU * i / 20.0
		pts.append(Vector2(cos(a) * 18.0, sin(a) * 4.0 + 4.0))
	shadow.polygon = pts
	shadow.color = Color(0, 0, 0, 0.35)
	add_child(shadow)
	body = Node2D.new()
	body.name = "Body"
	body.scale = Vector2(BODY_SCALE, BODY_SCALE)
	add_child(body)
	_part("Spare", "spare", cfg.spare)
	_part("Legs", "legs", cfg.legs)
	var torso := _part("Torso", "torso", cfg.torso)
	_part("Arms", "arms", cfg.arms)
	_part("Head", "head", cfg.head)
	rune = Util.sprite("spr_creature_rune_%s_v01" % cfg.rune)
	rune.hframes = 2
	rune.position = Vector2(24, 14) - PIVOTS.torso
	rune.z_index = 1
	rune.material = mat
	torso.add_child(rune)
	player = AnimationPlayer.new()
	add_child(player)
	var lib := AnimationLibrary.new()
	lib.add_animation("idle", _anim_idle())
	lib.add_animation("attack", _anim_attack())
	lib.add_animation("hurt", _anim_hurt())
	lib.add_animation("death", _anim_death())
	player.add_animation_library("", lib)
	player.play("idle")

func _part(node_name: String, key: String, art: String) -> Node2D:
	var pivot := Node2D.new()
	pivot.name = node_name
	pivot.position = ORG + PIVOTS[key] + OFFSETS[key]
	_base[node_name] = pivot.position
	var s := Util.sprite("spr_creature_%s_v01" % art, -PIVOTS[key])
	s.material = mat
	pivot.add_child(s)
	body.add_child(pivot)
	return pivot

func _process(_delta: float) -> void:
	if rune:
		rune.frame = int(Time.get_ticks_msec() / 125.0) % 2

## Corpo sem runa (inerte): cinza, sem brilho e parado.
func set_inert(on: bool) -> void:
	for pivot in body.get_children():
		var sp := pivot.get_child(0) as Sprite2D
		sp.modulate = Color(0.5, 0.52, 0.6) if on else Color.WHITE
	rune.visible = not on
	if on:
		player.pause()
	else:
		player.play("idle")

func play(anim: String) -> void:
	player.play(anim)
	if anim != "idle" and anim != "death":
		player.queue("idle")

func flash(amount: float = 1.0, dur: float = 0.14) -> void:
	mat.set_shader_parameter("flash_amount", amount)
	var tw := create_tween()
	tw.tween_method(func(v: float) -> void: mat.set_shader_parameter("flash_amount", v), amount, 0.0, dur)

# ---- animacoes ----
func _k(a: Animation, path: String, keys: Array, cubic: bool = true) -> void:
	var t := a.add_track(Animation.TYPE_VALUE)
	a.track_set_path(t, NodePath(path))
	a.track_set_interpolation_type(t, Animation.INTERPOLATION_CUBIC if cubic else Animation.INTERPOLATION_LINEAR)
	for k in keys:
		a.track_insert_key(t, k[0], k[1])

func _pos(part: String, off: Vector2) -> Vector2:
	return _base[part] + off

func _anim_idle() -> Animation:
	var a := Animation.new()
	a.length = 1.2
	a.loop_mode = Animation.LOOP_LINEAR
	_k(a, "Body/Torso:scale", [[0.0, Vector2(1, 1)], [0.6, Vector2(1, 1.035)], [1.2, Vector2(1, 1)]])
	_k(a, "Body/Head:position", [[0.0, _pos("Head", Vector2.ZERO)], [0.6, _pos("Head", Vector2(0, -2))], [1.2, _pos("Head", Vector2.ZERO)]])
	_k(a, "Body/Head:rotation", [[0.0, 0.0], [0.6, 0.04], [1.2, 0.0]])
	_k(a, "Body/Arms:rotation", [[0.0, 0.0], [0.6, 0.05], [1.2, 0.0]])
	_k(a, "Body/Spare:rotation", [[0.0, 0.0], [0.4, -0.12], [0.8, 0.06], [1.2, 0.0]])
	return a

func _anim_attack() -> Animation:
	var a := Animation.new()
	a.length = 0.6
	_k(a, "Body:position", [[0.0, Vector2.ZERO], [0.14, Vector2(-7, 0)], [IMPACT_T, Vector2(20, 0)], [0.35, Vector2(20, 0)], [0.6, Vector2.ZERO]])
	_k(a, "Body:rotation", [[0.0, 0.0], [0.14, -0.08], [IMPACT_T, 0.09], [0.35, 0.09], [0.6, 0.0]])
	_k(a, "Body/Arms:rotation", [[0.0, 0.0], [0.14, -1.0], [IMPACT_T, 0.8], [0.35, 0.8], [0.6, 0.0]])
	_k(a, "Body/Head:position", [[0.0, _pos("Head", Vector2.ZERO)], [0.14, _pos("Head", Vector2(-2, 1))], [IMPACT_T, _pos("Head", Vector2(4, 2))], [0.6, _pos("Head", Vector2.ZERO)]])
	_k(a, "Body/Torso:scale", [[0.0, Vector2(1, 1)], [0.14, Vector2(1.04, 0.96)], [IMPACT_T, Vector2(0.96, 1.04)], [0.6, Vector2(1, 1)]])
	_k(a, "Body/Spare:rotation", [[0.0, 0.0], [0.14, 0.25], [IMPACT_T, -0.3], [0.6, 0.0]])
	return a

func _anim_hurt() -> Animation:
	var a := Animation.new()
	a.length = 0.35
	_k(a, "Body:position", [[0.0, Vector2.ZERO], [0.06, Vector2(-6, 0)], [0.35, Vector2.ZERO]])
	_k(a, "Body:rotation", [[0.0, 0.0], [0.06, -0.12], [0.35, 0.0]])
	_k(a, "Body/Head:rotation", [[0.0, 0.0], [0.06, -0.3], [0.35, 0.0]])
	_k(a, "Body/Arms:rotation", [[0.0, 0.0], [0.06, 0.3], [0.35, 0.0]])
	return a

func _anim_death() -> Animation:
	var a := Animation.new()
	a.length = 1.4
	_k(a, "Body:rotation", [[0.0, 0.0], [0.6, PI / 2.0]])
	_k(a, "Body:position", [[0.0, Vector2.ZERO], [0.6, Vector2(-10, 6)]])
	_k(a, "Body:modulate:a", [[0.0, 1.0], [0.9, 1.0], [1.4, 0.0]], false)
	return a
