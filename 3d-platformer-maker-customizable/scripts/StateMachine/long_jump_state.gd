extends State

class_name LongJumpState


func enter():
	if !player.can_move_during_longjump:
		PlayerData.disable_movement = true

	player.velocity.y = sqrt(2.0 * player.long_jump_height * player.gravity)

	player.velocity.x = player.long_jump_velocity * player.direction.x
	player.velocity.z = player.long_jump_velocity * player.direction.z
	player.animation_player.play("LongJump")
	
func exit():
	PlayerData.disable_movement = false
	pass
func update(_delta: float):
	#if Input.is_action_just_released("jump"):
		#player.velocity.y *= 0.5
	if player.velocity.y > -player.jump_peak_threshold and player.velocity.y < player.jump_peak_threshold:
		state_machine.change_state("jumppeakstate")
		
	if player.velocity.y < -0.1 and !player.is_on_floor():
		state_machine.change_state("fallstate")
	if player.is_touching_wall() and !player.is_on_floor() and !player.animation_player.is_playing():
		state_machine.change_state("wallhugstate")
	
func physics_update(_delta: float):
	pass
