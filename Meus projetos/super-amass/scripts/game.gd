extends Node2D


# Nós
@onready var posicoes_leopardo = $Posicoes_leopardo
@onready var player = $Player
@onready var posicao_arara = $Posicao_arara


# Funções definidas na Godot
func _ready():
	
	player.texto_game_over.visible = false
	
	pontos = carregar_numero()
	player.texto_pontos.text = str(pontos)
	
func _process(_delta):
	
	pedra()
	
	if voltar_ao_menu():
	
		salvar_numero(pontos)


# Relacionado à arara 
var cena_arara = preload("res://cenas/arara.tscn")
var cena_pedra = preload("res://cenas/pedra.tscn")
var instancia_arara
var pedra_caiu = false

func _on_timer_gerador_arara_timeout() -> void:
	
	var numeros = range(0, 10)
	
	var numero = numeros.pick_random()
	
	if numero == 0:
	
		if player.permitir_acoes:
		
			instancia_arara = gerar_arara()

		#texto_aviso_arara.text = '↓ ↓ ↓'
		
		#timer_aviso_arara.start()
	
	pass
		
func gerar_arara():
	
	pedra_caiu = false
	
	var posicao_nova = posicao_arara.position
	
	var instancia_arara_nova = cena_arara.instantiate()
	
	instancia_arara_nova.global_position = posicao_nova
	
	add_child(instancia_arara_nova)
	
	return instancia_arara_nova

func pedra():
	
	if instancia_arara != null:
	
		if instancia_arara.position.x > player.position.x:
			
			if not pedra_caiu:
				
				jogar_pedra()

func jogar_pedra():
	
	var posicao_pedra = instancia_arara.position
	
	posicao_pedra[1] += 5
	
	var instancia_pedra = cena_pedra.instantiate()
	
	instancia_pedra.global_position = posicao_pedra
	
	add_child(instancia_pedra)
	
	pedra_caiu = true


# Relacionado ao guaxinim
var cena_guaxinim = preload("res://cenas/guaxinim.tscn")
var cena_papel = preload("res://cenas/papel.tscn")
var posicao_guaxinim 

func gerar_guaxinim():
	
	var instancia_guaxinim = cena_guaxinim.instantiate()
	
	instancia_guaxinim.global_position = gerar_posicao(player.position.x, player.position.y)
	
	add_child(instancia_guaxinim)
	
func gerar_posicao(x, y):
	
	var x_max = x + 50
	var x_min = x - 50
	
	var y_max = y + 33
	var y_min = y - 33
	
	# 170 e 80
	
	if x_max > 180:
		
		x_max = 180
	
	if x_min < 0:
		
		x_min = 0
		
	if y_max > 80:
		
		y_max = 80
	
	if y_min <  0:
		
		y_min = 0
		
	var posicao_guaxinim_nova = Vector2(randf_range(x_min, x_max), randf_range(y_min, y_max))
	
	return posicao_guaxinim_nova

func _on_timer_gerador_guaxinim_timeout() -> void:
	
	var numeros = range(0, 10)
	
	var numero = numeros.pick_random()
	
	if numero in [0, 5, 9]:
	
		if player.permitir_acoes:
		
			gerar_guaxinim()


# Relacionado ao leopardo
var cena_leopardo = preload("res://cenas/leopardo.tscn")
var total_leopardos = 0
var posicao_antiga_leopardo 
var posicao_leopardo 

func _on_timer_gerador_leopardo_timeout() -> void:
	
	if player.permitir_acoes:
		
		gerar_leopardo()
	
func gerar_leopardo():
	# Definindo a posição do inimigo
	while posicao_leopardo == posicao_antiga_leopardo:
		
		var lista_posicoes = posicoes_leopardo.get_children()
		
		posicao_leopardo = lista_posicoes.pick_random()
	
	posicao_antiga_leopardo = posicao_leopardo
	
	# Instanciando a cena inimigo
	var instancia_leopardo = cena_leopardo.instantiate()
	
	# Definindo a posição da instância 
	instancia_leopardo.global_position = posicao_leopardo.position
	
	# Adicionando a cena inimigo à cena principal
	add_child(instancia_leopardo)


# Relacionado aos pontos
const CAMINHO_SAVE := "user://save.dat"
var pontos: int

func carregar_numero() -> int:
	# Se o arquivo ainda não existir
	if not FileAccess.file_exists(CAMINHO_SAVE):
		
		return 0
	
	# Abrindo o arquivo para leitura e atribuindo à variável arquivo
	var arquivo := FileAccess.open(CAMINHO_SAVE, FileAccess.READ)
	
	if arquivo:
		
		# Usando get_var() para pegar o número escrito no arquivo - isso será o que a função retorna
		return arquivo.get_var()
	
	return 0
	
func salvar_numero(valor: int) -> void:
	# Abrindo o arquivo para escrita
	var arquivo := FileAccess.open(CAMINHO_SAVE, FileAccess.WRITE)
	
	if arquivo:
		
		# Guardando o parâmetro valor dentro do arquivo usando store_var()
		arquivo.store_var(valor)

func somar_ponto():
	pontos += 1
	
	player.texto_pontos.text = str(pontos)


# Outras funções
func game_over():
	
	salvar_numero(pontos)
	
	get_tree().change_scene_to_file("res://cenas/menu.tscn")

func voltar_ao_menu() -> bool:
	
	if Input.is_action_just_pressed("Esc"):
		
		get_tree().change_scene_to_file("res://cenas/menu.tscn")
		
		return true
	else:
		
		return false
