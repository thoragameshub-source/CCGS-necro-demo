# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends Node2D
## Inimigo da arena: folhas aprovadas (idle, attack, hit, death), uma direcao (oeste).

const Util := preload("res://scripts/util.gd")
const SIZES := {"cacador": 48, "arqueiro": 48, "brutamontes": 64}

signal finished(anim: String)

var kind: String = "cacador"
var size: int = 48
var spr: Sprite2D
var mat: ShaderMaterial
var anim: String = ""
var _loop: bool = true
var _fps: float = 6.0
var _t: float = 0.0
var _frames: int = 4
var _done: bool = false

func setup(k: String) -> void:
	kind = k
	size = SIZES[k]
	mat = Util.flash_material()
	mat.set_shader_parameter("outline_amount", 1.0)
	spr = Sprite2D.new()
	spr.centered = false
	spr.offset = Vector2(-size / 2.0, -size + 2)
	spr.material = mat
	add_child(spr)
	play("idle", 6.0, true)
	_t = randf() * 4.0

func play(a: String, fps: float = 8.0, loop: bool = true) -> void:
	anim = a
	_loop = loop
	_fps = fps
	_t = 0.0
	_done = false
	var tx := Util.tex("spr_enemy_%s_%s_west_v01" % [kind, a])
	spr.texture = tx
	_frames = int(tx.get_width() / size)
	spr.hframes = _frames
	spr.frame = 0

func flash(dur: float = 0.14) -> void:
	var tw := create_tween()
	tw.tween_method(func(v: float) -> void: mat.set_shader_parameter("flash_amount", v), 1.0, 0.0, dur)

func _process(delta: float) -> void:
	_t += delta * _fps
	var f := int(_t)
	if _loop:
		spr.frame = f % _frames
	elif f >= _frames:
		spr.frame = _frames - 1
		if not _done:
			_done = true
			finished.emit(anim)
	else:
		spr.frame = f
