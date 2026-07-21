extends State

class_name IdleState

func enter():
	player.velocity.x = 0
	player.velocity.z = 0

func update(delta: float):
	if player.jumpbuffertimer.time_left > 0 and player.is_on_floor():
		state_machine.change_state("jumpstate")
	elif (player.direction):
		state_machine.change_state("walkstate")
	if player.velocity.y < -0.1 and !player.is_on_floor():
		state_machine.change_state("fallstate")


		
	
func physics_update(delta: float):
	pass
	
func handle_input(event: InputEvent):
	pass
