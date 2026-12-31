extends CharacterBody2D

enum player_states {
	
	idle,
	move,
	jump,
	hold
}
var state: player_states = player_states.idle

var gravity: float = 980
func _process(delta) -> void:
	
	#print(player_states.keys()[state])
	
	match state:
		player_states.idle:
			idle_state()
		player_states.move:
			move_state()
		player_states.jump:
			jump_state()
		player_states.hold:
			hold_state()
	
	if not is_on_floor():
		velocity.y += delta * gravity
	move_and_slide()
	
func touching_object() -> Node:
	var touched_object: Node
	for count in get_slide_collision_count():
		touched_object = get_slide_collision(count).get_collider()
	return touched_object

func idle_state() -> void:
	move()
	if direction:
		go_to_move_state()
		return
	if Input.is_action_just_pressed('jump'):
		go_to_jump_state()
		return
	if touching_object() is RigidBody2D and Input.is_action_just_pressed('hold'):
		go_to_hold_state()
		return

func go_to_idle_state() -> void:
	state = player_states.idle
	
func move_state() -> void:
	move()
	if not direction:
		go_to_idle_state()
		return
	if Input.is_action_just_pressed('jump'):
		go_to_jump_state()
		return
	if touching_object() is RigidBody2D and Input.is_action_just_pressed('hold'):
		go_to_hold_state()
		return
	
func go_to_move_state() -> void:
	state = player_states.move
	
func jump_state() -> void:
	move()
	if is_on_floor():
		if direction:
			go_to_move_state()
		else:
			go_to_idle_state()
		return

func go_to_jump_state() -> void:
	state = player_states.jump
	jump()
	
func hold_state() -> void:
	move()
	if Input.is_action_just_pressed('jump'):
		exit_from_hold_state()
		go_to_jump_state()
		return
	if Input.is_action_just_pressed('hold'):
		if direction:
			exit_from_hold_state()
			go_to_move_state()
		else:
			exit_from_hold_state()
			go_to_idle_state()
		return
	
func go_to_hold_state() -> void:
	state = player_states.hold
	
func exit_from_hold_state() -> void:
	pass

var speed: float = 500
var direction: float = 0
func move() -> void:
	direction = Input.get_axis('left', 'right')
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

var jump_force: float = -500
func jump() -> void:
	if is_on_floor():
		velocity.y = jump_force

