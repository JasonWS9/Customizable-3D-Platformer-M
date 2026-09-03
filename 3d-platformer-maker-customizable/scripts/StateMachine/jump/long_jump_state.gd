extends State

class_name LongJumpState


func enter():
	
	player.jump_count = 0

	player.velocity.y = sqrt(2.0 * player_data.long_jump_height * player.gravity)

	player.velocity.x = player_data.long_jump_velocity * player.direction.x
	player.velocity.z = player_data.long_jump_velocity * player.direction.z
	player.animation_player.play("LongJump")
	
	GameManager.disable_rotation = true
	if !player_data.can_move_during_longjump:
		GameManager.disable_movement = true
	
func exit():
	GameManager.disable_movement = false
	GameManager.disable_rotation = false
	player.gravity = player_data.default_gravity
	
	
func update(_delta: float):
		
	if Input.is_action_just_pressed("spin"):
		state_machine.change_state("spinstate")
	if Input.is_action_just_pressed("dive"):
		state_machine.change_state("divestate")		
	if player.velocity.y < -0.1 and !player.is_on_floor():
		#state_machine.change_state("fallstate")
		player.gravity = player_data.falling_gravity
		
	if player.is_touching_wall() and !player.is_on_floor():
		state_machine.change_state("wallhugstate")
		
	if player.is_on_floor() and !player.was_on_floor:
		if player.direction:
			state_machine.change_state("walkstate")
		else: state_machine.change_state("idlestate")
		
func physics_update(_delta: float):
	pass
