extends Area2D

var permitir_movimento: bool = false

func _on_area_entered(_area: Area2D) -> void:
	
	permitir_movimento = true 
