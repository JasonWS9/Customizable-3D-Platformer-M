extends State

class_name LongJumpState


func enter():
	PlayerData.disable_movement = true

	player.velocity.y = sqrt(2.0 * player.long_jump_velocity.y * player.gravity)

	player.velocity.x = player.long_jump_velocity.x * player.direction.x
	player.velocity.z = player.long_jump_velocity.x * player.direction.z
	player.animation_player.play("LongJump")
	
func exit():
	PlayerData.disable_movement = false
	
func update(delta: float):
	if player.velocity.y < -0.1 and !player.is_on_floor():
		state_machine.change_state("fallstate")
	
func physics_update(delta: float):
	pass
