extends State

class_name LongJumpState


func enter():
	
	player.jump_count = 0

	player.velocity.y = sqrt(2.0 * player.long_jump_height * player.gravity)

	player.velocity.x = player.long_jump_velocity * player.direction.x
	player.velocity.z = player.long_jump_velocity * player.direction.z
	player.animation_player.play("LongJump")
	
	PlayerData.disable_rotation = true
	if !player.can_move_during_longjump:
		PlayerData.disable_movement = true
	
func exit():
	PlayerData.disable_movement = false
	PlayerData.disable_rotation = false
	player.gravity = player.default_gravity
	
	
func update(_delta: float):
		
	if Input.is_action_just_pressed("spin"):
		state_machine.change_state("spinstate")
	if Input.is_action_just_pressed("dive"):
		state_machine.change_state("divestate")		
	if player.velocity.y < -0.1 and !player.is_on_floor():
		#state_machine.change_state("fallstate")
		player.gravity = player.falling_gravity
		
	if player.is_touching_wall() and !player.is_on_floor():
		state_machine.change_state("wallhugstate")
		
	if player.is_on_floor() and !player.was_on_floor:
		if player.direction:
			state_machine.change_state("walkstate")
		else: state_machine.change_state("idlestate")
		
func physics_update(_delta: float):
	pass
