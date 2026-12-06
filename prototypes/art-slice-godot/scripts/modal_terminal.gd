# PROTOTYPE - NOT FOR PRODUCTION
# Question: criatura por pecas + feel dao peso e legibilidade a 640x360?
# Date: 2026-12-06
extends "res://scripts/modal.gd"
## Terminal: papel de parede e 5 apps aprovados; o conteudo dos apps e so ilustrativo.

const APPS := [
	{"id": "shopping", "name": "SHOPPING", "text": "LOJA DE PECAS, RUNAS E EQUIPAMENTOS. (CONTEUDO FORA DO ESCOPO DA FATIA)"},
	{"id": "relatorio", "name": "RELATORIO", "text": "BALANCO DO DIA: VERBA, COTA E META. (FORA DO ESCOPO DA FATIA)"},
	{"id": "emails", "name": "E-MAILS", "text": "1 NAO LIDO: BOM DIA, EQUIPE! A EMPRESA CONFIA NOS SEUS RESULTADOS."},
	{"id": "manutencao", "name": "MANUTENCAO", "text": "MELHORIA DAS ESTACOES POR PONTOS. (FORA DO ESCOPO DA FATIA)"},
	{"id": "planta", "name": "PLANTA", "text": "REORGANIZA O LAYOUT DO PATIO. (FORA DO ESCOPO DA FATIA)"},
]

var idx := 0
var dyn: Node2D

func _ready() -> void:
	add_child(Util.sprite("ui_terminal_wallpaper_v01", Vector2(0, 40)))
	add_child(Util.label("TERMINAL DA EMPRESA", Vector2(14, 50), Color("E0B04C"), 12))
	add_child(Util.label("SETAS OU CLIQUE: ESCOLHER APP   ESC: FECHAR", Vector2(14, 306), Color("9AA3B5"), 8))
	dyn = Node2D.new()
	add_child(dyn)
	_refresh()

func _refresh() -> void:
	for c in dyn.get_children():
		c.queue_free()
	for i in APPS.size():
		var n: String = APPS[i].id
		var tex := "ui_terminal_app_%s_%s_v01" % [n, "selected" if i == idx else "normal"]
		dyn.add_child(Util.sprite(tex, Vector2(34 + i * 116, 84)))
		dyn.add_child(Util.label(APPS[i].name, Vector2(34 + i * 116 - 8, 152), Color("E0B04C") if i == idx else Color("D8DEE9"), 8, HORIZONTAL_ALIGNMENT_CENTER, 112))
	dyn.add_child(nine("ui_panel_glass_v01", Rect2(40, 190, 560, 96)))
	dyn.add_child(Util.label(APPS[idx].name, Vector2(56, 202), Color("E0B04C"), 12))
	dyn.add_child(Util.label(APPS[idx].text, Vector2(56, 228), Color("D8DEE9"), 8, HORIZONTAL_ALIGNMENT_LEFT, 528))

func _key(k: int) -> void:
	match k:
		KEY_LEFT, KEY_A: idx = maxi(idx - 1, 0)
		KEY_RIGHT, KEY_D: idx = mini(idx + 1, APPS.size() - 1)
	_refresh()

func _click(p: Vector2) -> void:
	for i in APPS.size():
		if Rect2(34 + i * 116, 84, 96, 64).has_point(p):
			idx = i
			_refresh()
			return
