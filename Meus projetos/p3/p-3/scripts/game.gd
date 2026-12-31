extends Node2D

func _ready() -> void:
	pass

@onready var new_target: Timer = $New_target
@onready var points: Control = $Points
func _process(_delta) -> void:
	
	delete_interval = calculate_delete_interval(points.points)
	new_target.wait_time = calculate_generation_target_interval(points.points)
	if max_targets_on_scene(total_targets_on_scene):
		get_tree().reload_current_scene()

var target_scene: PackedScene = preload("uid://c6mgk6sgkne1n")
var total_targets_on_scene: int = 0
func generate_target() -> void:
	
	var target_instance: Node = target_scene.instantiate()
	target_instance.global_position = generate_random_position()
	add_child(target_instance)
	total_targets_on_scene += 1

func generate_random_position() -> Vector2:
	
	return Vector2(randi_range(40, 1112), randi_range(40, 608))

func _on_new_target_timeout() -> void:
	
	generate_target()
		
var delete_interval: float
func calculate_delete_interval(pt: int) -> float:
	
	if pt < 10:
		delete_interval = 5.0
	elif pt < 20:
		delete_interval = 4.0
	elif pt < 30:
		delete_interval = 3.0
	elif pt < 40:
		delete_interval = 2.0
	elif pt < 50:
		delete_interval = 1.0
	elif pt < 60:
		delete_interval = 0.5
	
	return delete_interval

var target_interval: float
func calculate_generation_target_interval(pt: int) -> float:
	
	if pt < 10:
		target_interval = 3.0
	elif pt < 20:
		target_interval = 2.5
	elif pt < 30:
		target_interval = 2.0
	elif pt < 40:
		target_interval = 1.5
	elif pt < 50:
		target_interval = 1.0
	elif pt < 60:
		target_interval = 0.5
	
	return target_interval

func max_targets_on_scene(total: int) -> bool:
	
	if total >= 5:
		return true
	else:
		return false
