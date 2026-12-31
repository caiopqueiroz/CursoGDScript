extends CharacterBody2D

var gravity: float = 980 * 2
var jump_velocity: float = 750

enum player_states {
	idle,
	jump,
	hitted,
	move,
	on_platform
}
var state = player_states.idle

func _physics_process(delta):
	
	#print(player_states.find_key(state))
	
	match state:
		player_states.idle:
			idle_state()
			pass
		player_states.jump:
			jump_state()
			pass
		player_states.hitted:
			hitted_state()
			pass
		player_states.move:
			move_state()
			pass
		player_states.on_platform:
			on_platform_state()
			pass
	
	if not is_on_floor():
		velocity.y += gravity * delta
		
	move_and_slide() 

func idle_state() -> void:
	move()
	
	if direction:
		go_to_move_state()
		return
	if Input.is_action_pressed("Jump"):
		go_to_jump_state()
		return
	if hitted:
		go_to_hitted_state()
		return
	if detect_collision_with_platform():
		go_to_on_platform_state()
		return

func jump_state() -> void:
	move()
	
	if is_on_floor():
		if direction:
			go_to_move_state()
		else:
			go_to_idle_state()
		return
	if hitted:
		go_to_hitted_state()
		return
	if detect_collision_with_platform():
		go_to_on_platform_state()
		return

var hitted: bool = false
func hitted_state() -> void:
	pass

func move_state() -> void:
	move()
	
	if !direction:
		go_to_idle_state()
		return
	if Input.is_action_pressed('Jump'):
		go_to_jump_state()
		return
	if hitted:
		go_to_hitted_state()
		return
	if detect_collision_with_platform():
		go_to_on_platform_state()
		return

func on_platform_state() -> void:
	move()
	
	if Input.is_action_pressed('Jump'):
		exit_from_on_platform_state()
		go_to_jump_state()
		return
	if hitted:
		exit_from_on_platform_state()
		go_to_hitted_state()
		return
	if direction:
		exit_from_on_platform_state()
		go_to_move_state()
		return

func go_to_idle_state() -> void:
	state = player_states.idle

func go_to_jump_state() -> void:
	velocity.y -= jump_velocity
	state = player_states.jump
	
func go_to_hitted_state() -> void:
	add_to_group('Moved')
	state = player_states.hitted
	
func go_to_move_state() -> void:
	state = player_states.move

func go_to_on_platform_state() -> void:
	add_to_group('Moved')
	state = player_states.on_platform
	
func exit_from_on_platform_state() -> void:
	remove_from_group('Moved')

var speed: float = 500
var direction: float
func move() -> void:
	
	direction = Input.get_axis('ui_left', 'ui_right')
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

func detect_collision_with_platform() -> bool:
	
	for conter in get_slide_collision_count():
		var collision = get_slide_collision(conter)
		var touched_object = collision.get_collider()
		
		if touched_object.name == 'Platform_shape':
			return true
		
	return false
	
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	
	await get_tree().create_timer(0.5).timeout
	get_tree().call_deferred('reload_current_scene')
