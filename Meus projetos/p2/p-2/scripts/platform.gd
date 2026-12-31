extends Area2D
@onready var timer_up: Timer = $Timer_up
@onready var player: CharacterBody2D = $"../Player"
@onready var player_pusher: CollisionShape2D = $Player_pusher

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	
	await get_tree().create_timer(0.5).timeout
	queue_free()

func _physics_process(delta): 
	
	vertical_moving(delta)
	
var velocity_y: float = 250
func vertical_moving(delta) -> void:
	
	if up:
		position.y -= velocity_y * delta
	if not up:
		position.y += velocity_y * delta

var up: bool = false
func _on_timer_up_timeout() -> void:
	
	if up:
		up = false
	else:
		up = true

func _on_body_shape_entered(_body_rid: RID, body: Node2D, _body_shape_index: int, local_shape_index: int) -> void:
	
	var hitted_collision := shape_owner_get_owner(shape_find_owner(local_shape_index))
	
	if hitted_collision == player_pusher:
		if (body.name == 'Player'):
			player.hitted = true
