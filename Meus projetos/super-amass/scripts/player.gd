extends CharacterBody2D

# Variáveis 
@export var velocidade = 100
var direcao = 'baixo'
var posicao
var instancia_espada = null
var cena_espada = preload('res://cenas/espada.tscn')
var invencivel = false
var permitir_acoes = true
var panda_costas = load("res://sprites/Sprites 8 bits/png/Panda costas.png")
var panda_frente = load("res://sprites/Sprites 8 bits/png/Panda.png")
const VELOCIDADE = 50
const ATRITO = 0.25
var espada 
var total_vidas = 3
var contador = 0
var contato = false
var direcao_v

enum estados_player {
	
	parado,
	movendo,
	ataque,
	dano
}

var estado: estados_player = estados_player.parado

# Referências a nós
@onready var posicoes_espada = $Posicoes_espada
@onready var timer_excluir = $Timer_excluir
@onready var vidas = [$CanvasLayer/Vida1, $CanvasLayer/Vida2, $CanvasLayer/Vida3]
@onready var timer_invencivel = $Timer_invencivel
@onready var game = get_parent()
@onready var texto_pontos = $CanvasLayer/Texto_pontos
@onready var texto_game_over = $CanvasLayer/Texto_game_over
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	
	pass

func _physics_process(delta):
	
	#print(estados_player.keys()[estado])
	
	if permitir_acoes:
	
		match estado:
			
			estados_player.parado:
				
				parado(delta)
				
			estados_player.movendo:
				
				movendo(delta)
				
			estados_player.ataque:
				
				ataque(delta)
			
			estados_player.dano:
				
				dano(delta)
	
	morte()

func parado(delta):
	
	direcao_v = mover(delta)
	
	trocar(direcao_v)
	
	if velocity.x != 0 or velocity.y != 0:
		
		go_to_movendo()
		
		return
		
	if Input.is_action_just_pressed("Ataque"):
		
		go_to_ataque()
		
		return
		
	if contato:
		
		go_to_dano()
		
		contato = false
		
		return

func movendo(delta):
	
	direcao_v = mover(delta)
	
	trocar(direcao_v)
	
	if velocity.x == 0 and velocity.y == 0:
		
		go_to_parado()
		
		return
		
	if Input.is_action_just_pressed("Ataque"):
		
		go_to_ataque()
		
		return
		
	if contato:
		
		go_to_dano()
		
		contato = false
		
		return

func ataque(delta):
	
	direcao_v = mover(delta)
	
	trocar(direcao_v)
		
	if contato:
		
		go_to_dano()
		
		contato = false
		
		return

func dano(delta):
	
	direcao_v = mover(delta)
	
	trocar(direcao_v)
	
func go_to_parado():
	
	estado = estados_player.parado
	
func go_to_movendo():
	
	estado = estados_player.movendo	
		
func go_to_ataque():
	
	estado = estados_player.ataque
	
	sacar_espada()
	
	timer_excluir.start()

func go_to_dano():
	
	estado = estados_player.dano
	
	if total_vidas > 0:
		
		vidas[contador].visible = false
		
		contador += 1
		
		total_vidas -= 1
	
	timer_invencivel.start()
	
func _on_timer_invencivel_timeout() -> void:
	
	if velocity.x == 0 and velocity.y == 0:
		
		exit_from_dano()
		go_to_parado()
	else:
		
		exit_from_dano()
		go_to_movendo()
		
	return

func _on_timer_excluir_timeout() -> void:
		
	guardar_espada()
	
	if velocity.x == 0 and velocity.y == 0:
		
		go_to_parado()
	else:
		
		go_to_movendo()
	
	return

func exit_from_dano():
	
	sprite.play('padrao')
		
func sacar_espada():
	# Usando o nó referenciado Posicao_espada para definí-la
	var lista_posicoes = posicoes_espada.get_children()
	
	# Instanciando a cena pré-carregada da espada e atribuindo a variável instancia_espada
	instancia_espada = cena_espada.instantiate()
	
	# Definindo a posição da espada de acordo com a variável direção
	if direcao == 'direita':
		posicao = lista_posicoes[1]
	if direcao == 'esquerda':
		posicao = lista_posicoes[0]
	if direcao == 'cima':
		posicao = lista_posicoes[2]
		
		# Ajustando a rotação da espada
		instancia_espada.rotation = 89.5
		
		instancia_espada.z_index = 0
	if direcao == 'baixo':
		posicao = lista_posicoes[3]
	
		instancia_espada.rotation = -89.5
	
	# Aplicando a posição à espada de acordo com a direção do player
	instancia_espada.global_position = posicao.position
	
	# Por fim, usando a função add_child() para fazer com que a espada de fato apareça na tela 
	add_child(instancia_espada)
	
	espada = instancia_espada
	
func guardar_espada():
	# Se a cena da espada estiver instanciada na variável instancia_espada - ou seja, se ela não for nula
	if instancia_espada != null:
		# Utilizando queue_free() para removê-la e tornando nula novamente - desse modo, ela só permanecerá ativa enquanto o jogador pressionar a tecla, caso constrário, será deletada imediatamente
		instancia_espada.queue_free()
		instancia_espada = null
	
func mover(delta):
	
	var direcao_ve := Input.get_axis('ui_up', 'ui_down')
	
	var direcao_h := Input.get_axis('ui_left', 'ui_right')
	
	if direcao_ve:
		
		velocity.y = direcao_ve * VELOCIDADE
	else:
		
		velocity.y = move_toward(velocity.y, 0, ((VELOCIDADE / ATRITO) * delta))
		
	if direcao_h:
		
		velocity.x = direcao_h * VELOCIDADE
		
		if estado != estados_player.dano:
			
			sprite.play('padrao')
	else:
		
		velocity.x = move_toward(velocity.x, 0, ((VELOCIDADE / ATRITO) * delta))
		
	move_and_collide(velocity * delta)
	
	if direcao_ve > 0:
		
		direcao = 'baixo'
		
		#sprite.play('padrao')
	elif direcao_ve < 0:
		
		direcao = 'cima'
		
		#sprite.play('costas')
	
	if direcao_h > 0:
		
		direcao = 'direita'
		
		#sprite.play('padrao')
	elif direcao_h < 0:
		
		direcao = 'esquerda'
		
		#sprite.play('padrao')
		
	return direcao_ve
		
func morte():
	
	if total_vidas <= 0:
	
		permitir_acoes = false 
		
		texto_game_over.visible = true
		
		sprite.visible = false
		
		if Input.is_action_pressed('Ataque'):
			
			game.game_over()

func _on_colisao_fisica_body_entered(corpo):
	
	if corpo == self:
		
		return
		
	if estado != estados_player.dano:
		
		if corpo is CharacterBody2D:
			
			contato = true
			
			return
		
func trocar(direcao_ve):
	
	if estado != estados_player.dano:
		
		if direcao_ve > 0:
			
			sprite.play('padrao')
		elif direcao_ve < 0:
			
			sprite.play('costas')
	else:
		
		if direcao_ve > 0 or direcao_ve == 0:
			
			sprite.play('dano_padrao')
		elif direcao_ve < 0:
				
			sprite.play('dano_costas')
	
	
	
