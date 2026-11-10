extends CharacterBody2D

var cena_papel = preload("res://cenas/papel.tscn")
var h_max_arco = 15.0
var novo_projetil

@onready var posicao_projetil: Marker2D = $Posicao_projetil
@onready var player = get_tree().get_first_node_in_group("Player")
@onready var timer_projetil: Timer = $Timer_projetil
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready():
	
	if player.position.x < position.x:
		
		sprite.flip_h = true

func _process(_delta):
	
	pass

func projetil():
		
	var instancia_papel = cena_papel.instantiate() as RigidBody2D
	
	instancia_papel.global_position = posicao_projetil.global_position
	
	get_tree().current_scene.add_child(instancia_papel)
	
	return instancia_papel
	
func lancar_projetil(posicao_player: Vector2):
	
	novo_projetil = projetil()
	
	var g: float = ProjectSettings.get_setting("physics/2d/default_gravity")	
	g *= novo_projetil.gravity_scale
	
	var v_inicial = velocidade(novo_projetil.global_position, posicao_player, h_max_arco, g)
	
	novo_projetil.linear_velocity = v_inicial
	
func velocidade(origem: Vector2, destino: Vector2, altura: float, gravidade: float):
	
	var deslocamento_x = destino.x - origem.x
	var deslocamento_y = destino.y - origem.y
	
	var h_real = altura
	
	if deslocamento_y < 0:
		
		h_real = altura - deslocamento_y
		
	if h_real <= 0 or gravidade <= 0:
		
		return Vector2.ZERO
		
	var vel_v = -sqrt(2 * gravidade * h_real)
	
	var t_subida = sqrt(2 * h_real / gravidade)
	#var t_descida = sqrt(2 * (h_real - deslocamento_y) / gravidade)
	var t_descida = t_subida
	var t_total = t_subida + t_descida
	
	if t_total == 0:
		
		return Vector2.ZERO
		
	var vel_h = deslocamento_x / t_total
	
	return Vector2(vel_h, vel_v)

func _on_timer_projetil_timeout() -> void:
	
	sprite.play('cuspindo')
	
	await get_tree().create_timer(0.75).timeout
	
	lancar_projetil(player.global_position)
	
func _on_timer_excluir_timeout() -> void:
	
	sprite.play('descendo')
	
	await get_tree().create_timer(1.0).timeout
	
	queue_free()
