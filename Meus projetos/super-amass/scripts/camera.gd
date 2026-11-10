extends Camera2D

var alvo: Node2D

func _ready() -> void:
	
	pegar_alvo()

func _process(_delta: float) -> void:
	
	if alvo != null:
		
		position = alvo.position
	
func pegar_alvo():
	
	alvo = get_tree().get_first_node_in_group('Player')
	
	
