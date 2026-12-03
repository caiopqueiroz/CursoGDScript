extends Area2D


@onready var game = get_parent().get_parent()
@onready var player = get_parent()


enum estados_espada {
	
	ativa,
	inativa
}
var estado: estados_espada = estados_espada.inativa
var corpo_que_tocou_espada


func _ready():
	
	estado = estados_espada.ativa

func _process(_delta):
	
	print(estados_espada.keys()[estado])
	
	match estado:
		
		estados_espada.ativa:
			
			ativa()
		estados_espada.inativa:
			
			inativa()
			

func ativa() -> void:
	
	if corpo_tocou():
		
		eliminar_inimigo(corpo_que_tocou_espada)
	
func inativa() -> void:
	
	pass
	
func go_to_ativa() -> void:
	
	pass
	
func go_to_inativa() -> void:
	
	estado = estados_espada.inativa
	
func exit_from_ativa() -> void:
	
	pass
	
func exit_from_inativa() -> void:
	
	pass

func _on_body_entered(corpo):
	
	corpo_que_tocou_espada = corpo
	
func corpo_tocou() -> bool:
	
	if corpo_que_tocou_espada:
		
		return true
	else:
		
		return false
	
func eliminar_inimigo(corpo):
	
	corpo.queue_free()
	
	game.total_leopardos -= 1
	
	game.somar_ponto()
