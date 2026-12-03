extends Area2D

var aceleracao = 40

@onready var pedra = $"."
@onready var game = get_parent()
@onready var player = get_tree().get_first_node_in_group('Player')

func _physics_process(delta):
	
	position.y += aceleracao * delta
	
	# Usando a função clampf para travar a posição da Area2D e não deixar que a velocidade cresça infinitamente
	position.y = clampf(position.y, -73, position.y)
		
func _on_body_entered(corpo):
		
	var nome = corpo.scene_file_path

	if nome.get_file().get_basename() == 'player':
	
		player.contato = true
		
		queue_free()

func _on_area_entered(area):
	
	var nome = area.scene_file_path.get_file().get_basename()
	
	if nome == 'espada':
		
		queue_free()
		
