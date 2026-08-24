extends State

class_name JumpState

var max_jumps: int = 2
var jump_height: float

func enter():
	if player.jump_count > max_jumps:
		player.jump_count = 0
	
	if player.jump_count == 0:
		jump_height = player.jump_height
		player.animation_player.play("Jump")
	elif player.jump_count == 1:
		jump_height = player.double_jump_height
		player.animation_player.play("Jump2")
	elif player.jump_count == 2: 
		if abs(player.velocity.x) > 4 or abs(player.velocity.z) > 4:
			jump_height = player.triple_jump_height
			player.animation_player.play("Jump3")
		else:
			jump_height = player.jump_height
			player.animation_player.play("Jump")
		
	player.velocity.y = sqrt(2.0 * jump_height * player.gravity)

	player.jump_count += 1
	
func update(delta: float):
	if player.velocity.y < -0.1 and !player.is_on_floor():
		state_machine.change_state("fallstate")
	
func physics_update(delta: float):
	pass
	
