extends RigidBody2D

enum box_states {
	
	idle,
	move
}

@onready var player: CharacterBody2D = get_parent().get_node('Player')
var dict: Dictionary[String, int] = {'hold': 3}
var state: box_states = box_states.idle
func _process(_delta) -> void:
	
	print(box_states.keys()[state])
	
	match state:
		box_states.idle:
			idle_state()
		box_states.move:
			move_state()
		
func idle_state() -> void:
	if player.state == dict['hold']:
		go_to_move_state()
		return
	
func go_to_idle_state() -> void:
	state = box_states.idle
	
func move_state() -> void:
	if player.state != dict['hold']:
		go_to_idle_state()
		return
	
func go_to_move_state() -> void:
	state = box_states.move
