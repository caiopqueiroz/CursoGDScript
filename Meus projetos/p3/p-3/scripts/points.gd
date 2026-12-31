extends Control

var points: int = 0
@onready var label: Label = $Label

func _process(_delta) -> void:
	
	label.text = str(points)
