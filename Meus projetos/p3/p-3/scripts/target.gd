extends Area2D

@onready var change_direction: Timer = $Change_direction
func _ready() -> void:
	change_direction.start()

@onready var game: Node2D = get_parent()
@onready var delete: Timer = $Delete
func _process(_delta) -> void:
	
	delete.wait_time = game.delete_interval
	move_target(current_direction)
	verify_position(position.x, position.y)

@onready var points: Control = get_parent().get_node("Points")	
func _on_button_pressed() -> void:
	points.points += 1
	delete_target()

func _on_delete_timeout() -> void:
	delete_target()

func delete_target() -> void:
	
	game.total_targets_on_scene -= 1
	queue_free()

var directions: Array[String] = ['up', 'down', 'left', 'right']
var current_direction: String = directions.pick_random()
func _on_change_direction_timeout() -> void:
	
	current_direction = directions.pick_random()
	
var velocity: float = 3.0
func move_target(c_direction: String) -> void:
	
	match c_direction:
		'up':
			position.y -= velocity
		'down':
			position.y += velocity
		'left':
			position.x -= velocity
		'right':
			position.x += velocity
			
func verify_position(h_position: float, v_position: float) -> void:
	if h_position > 1152:
		current_direction = 'left'
	elif h_position < 0:
		current_direction = 'right'
	elif v_position > 648:
		current_direction = 'up'
	elif v_position < 0:
		current_direction = 'down'
