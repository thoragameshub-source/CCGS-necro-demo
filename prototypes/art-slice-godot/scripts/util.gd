# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel (hit-stop, shake, flash) dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends RefCounted
## Helpers de textura, shader de flash, fonte bitmap e labels.

const FlashShader := preload("res://scripts/canvas_fx_flash.gdshader")
const Strip := preload("res://scripts/strip.gd")

static var _cache: Dictionary = {}
static var _mat: ShaderMaterial = null
static var _fonts: Dictionary = {}

static func tex(name: String) -> Texture2D:
	if not _cache.has(name):
		_cache[name] = load("res://assets/%s.png" % name)
	return _cache[name]

static func flash_material() -> ShaderMaterial:
	var m := ShaderMaterial.new()
	m.shader = FlashShader
	return m

static func sprite(name: String, pos: Vector2 = Vector2.ZERO) -> Sprite2D:
	var s := Sprite2D.new()
	s.texture = tex(name)
	s.centered = false
	s.position = pos
	return s

## Tira horizontal animada: frame_w define o numero de quadros.
static func strip(name: String, frame_w: int, fps: float, pos: Vector2 = Vector2.ZERO) -> Sprite2D:
	var s: Sprite2D = Strip.new()
	s.texture = tex(name)
	s.centered = false
	s.hframes = int(s.texture.get_width() / frame_w)
	s.fps = fps
	s.position = pos
	return s

static func font(size: int) -> Font:
	if not _fonts.has(size):
		_fonts[size] = load("res://assets/ui_font_%d_v01.fnt" % size)
	return _fonts[size]

static func label(text: String, pos: Vector2, color: Color = Color("D8DEE9"), size: int = 8, align: int = HORIZONTAL_ALIGNMENT_LEFT, width: float = 0.0) -> Label:
	var l := Label.new()
	l.text = text.to_upper()
	l.add_theme_font_override("font", font(size))
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	l.horizontal_alignment = align
	if width > 0.0:
		l.custom_minimum_size = Vector2(width, 0)
		l.size = Vector2(width, 12)
	l.position = pos
	return l
