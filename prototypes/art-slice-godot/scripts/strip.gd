# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends Sprite2D
## Sprite que cicla os quadros de uma tira horizontal.

var fps: float = 4.0
var _t: float = randf() * 4.0

func _process(delta: float) -> void:
	_t += delta * fps
	frame = int(_t) % maxi(hframes, 1)
