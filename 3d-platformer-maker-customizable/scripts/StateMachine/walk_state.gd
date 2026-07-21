extends State

class_name WalkState

func enter():
	pass
	
func update(delta: float):
	if !player.direction:
		state_machine.change_state("idlestate")
	if player.jumpbuffertimer.time_left > 0 and player.is_on_floor():
		state_machine.change_state("jumpstate")
	
func physics_update(delta: float):
	pass
