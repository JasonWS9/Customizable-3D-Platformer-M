extends State

class_name JumpState

var max_jumps: int = 2

func enter():
	if player.jump_count > max_jumps:
		player.jump_count = 0
	
	if player.jump_count == 0:
		player.velocity.y = player.jump_velocity
	elif player.jump_count == 1:
		player.velocity.y = player.double_jump_velocity
	elif player.jump_count == 2:
		player.velocity.y = player.triple_jump_velocity

	player.jump_count += 1
	
func update(delta: float):
	if player.velocity.y < -0.1 and !player.is_on_floor():
		state_machine.change_state("fallstate")
	
func physics_update(delta: float):
	pass
	
