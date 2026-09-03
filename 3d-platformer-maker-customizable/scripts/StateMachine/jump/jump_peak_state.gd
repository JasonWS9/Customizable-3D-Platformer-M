extends State

class_name JumpPeakState

func enter():
	player.gravity = player_data.jump_peak_gravity
	
func exit():
	player.gravity = player_data.default_gravity
	pass
	
func update(_delta: float):
	
	if Input.is_action_just_pressed("spin"):
		state_machine.change_state("spinstate")
	if Input.is_action_just_pressed("dive"):
		state_machine.change_state("divestate")	
	if player.is_on_floor():
		if player.direction:
			state_machine.change_state("walkstate")
		else: state_machine.change_state("idlestate")
	if player.is_touching_wall() and !player.is_on_floor():
		state_machine.change_state("wallhugstate")	
		
	if !(player.velocity.y > -player_data.jump_peak_threshold and player.velocity.y < player_data.jump_peak_threshold):
		if player.velocity.y < -0.1 and !player.is_on_floor():
			state_machine.change_state("fallstate")
	
func physics_update(_delta: float):
	pass
	
