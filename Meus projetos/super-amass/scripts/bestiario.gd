extends Control


var botoes: Array[Button]
@onready var pag1: Label = $"MarginContainer/HBoxContainer/Pag1/1"
@onready var pag2: Label = $"MarginContainer/HBoxContainer/Pag2/2"
@onready var seta_esquerda: Button = $MarginContainer/HBoxContainer3/Seta_esquerda


func _ready() -> void:

	definindo_foco_botao()
	
	definindo_texto_paginas_iniciais()
	
	conectando_botoes_as_funcoes()

func _process(_delta) -> void:
	
	visibilidade_seta_esquerda()
	
	if Input.is_action_just_pressed('Esc'):
		
		voltar_ao_menu()
		

# Relacionado às pagins
func passar_pagina():
	
	pag1.text = str(int(pag1.text) + 2)
	pag2.text = str(int(pag2.text) + 2)
	
func voltar_pagina():
	
	if possivel_voltar_pagina():
		
		pag1.text = str(int(pag1.text) - 2)
		pag2.text = str(int(pag2.text) - 2)

func possivel_voltar_pagina() -> bool:
	
	if (int(pag1.text) == 1):
		
		return false
	else:
		
		return true


# Relacionado aos botões
func visibilidade_seta_esquerda() -> void:
	
	if possivel_voltar_pagina():
		
		seta_esquerda.visible = true
	else:
		
		seta_esquerda.visible = false
		
		definindo_foco_botao()

func definindo_foco_botao() -> void:
	
	botoes.assign(get_tree().get_nodes_in_group('Botoes'))
	
	for botao in botoes:
		
		if botao.name == 'Seta_direita':
			
			botao.grab_focus()

func definindo_texto_paginas_iniciais() -> void:
	
	pag1.text = str(1)
	pag2.text = str(2)
	
func conectando_botoes_as_funcoes() -> void:
	
	for botao in botoes:
		
		if botao is BaseButton and botao.name == 'Seta_direita':
		
			botao.pressed.connect(passar_pagina)
		if botao is BaseButton and botao.name == 'Seta_esquerda':
			
			botao.pressed.connect(voltar_pagina)

func voltar_ao_menu() -> void:

	get_tree().change_scene_to_file("res://cenas/menu.tscn")
	
