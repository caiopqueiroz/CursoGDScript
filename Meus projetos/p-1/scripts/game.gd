extends Node2D

var grid: Array[Array] = []
func _ready() -> void:
	for cont in range(3):
		var line: Array[Area2D] = []
		grid.append(line)
	
	block_positions = positions_grid.get_children()
	for cont in range(9):
		instantiate_new_block(cont)

@onready var positions_grid: Node2D = get_node('Grid')
var block_positions: Array[Node] = [] 
var block_scene: PackedScene = preload("uid://dcx4y8wdpsh4n")
func instantiate_new_block(cont: int) -> void:
	var block_instance: Area2D = block_scene.instantiate()
	block_instance.global_position = block_positions[cont].position
	add_block_to_grid(cont, block_instance)
	add_child(block_instance)

func add_block_to_grid(cont: int, block: Node) -> void:
	if cont in [0, 1, 2]:
		grid[0].append(block)
	elif cont in [3, 4, 5]:
		grid[1].append(block)
	else:
		grid[2].append(block)
