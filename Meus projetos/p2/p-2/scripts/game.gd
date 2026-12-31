extends Node2D

var moved_objects: Array[Node]
var move_velocity = 250

@onready var platform_positions_node: Node2D = $Platform_positions
var platform_positions: Array[Node] = []

func _ready():
	
	platform_positions = platform_positions_node.get_children()
	
func _physics_process(delta):
	
	moving_platforms(delta)
	pass

func moving_platforms(delta) -> void:

	moved_objects = get_tree().get_nodes_in_group("Moved")
	
	for object in moved_objects:
		
		object.position.x -= move_velocity * delta

func new_platform_position(l_position: Vector2) -> Vector2:
	
	if l_position != null:
		
		var marker: Node = platform_positions.pick_random()
		
		while marker.position == l_position:
			
			marker = platform_positions.pick_random()
		
		return marker.position
	else:
		
		var marker: Node = platform_positions.pick_random()
		return marker.position

var last_position: Vector2 
func generate_platform() -> void:
	
	const platform_scene: PackedScene = preload("res://entities/platform.tscn")
	var platform_instance = platform_scene.instantiate()
	
	var current_position: Vector2 = new_platform_position(last_position)
	platform_instance.global_position = current_position
	
	platform_instance.add_to_group("Moved")
	
	add_child(platform_instance)
	
	last_position = current_position
	
func _on_timer_new_platform_timeout() -> void:
	
	generate_platform()
