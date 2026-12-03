extends RigidBody2D

@onready var player = get_tree().get_first_node_in_group('Player')

func _ready():
		
	await get_tree().create_timer(5.0).timeout

func _physics_process(_delta):
	
	pass
	
func _on_body_entered(corpo) -> void:
	
	var nome = corpo.scene_file_path

	if nome.get_file().get_basename() == 'player':
	
		player.contato = true
		
		queue_free()
	else:
		
		queue_free()
