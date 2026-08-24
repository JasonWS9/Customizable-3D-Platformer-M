extends State

class_name FallState

func enter():
	print_debug("entering fall state")
	player.gravity = player.falling_gravity
	#player.animation_player.play("Fall")
	
func exit():
	player.gravity = player.default_gravity
	pass
	
func update(delta: float):
	if player.is_on_floor():
		if player.direction:
			state_machine.change_state("walkstate")
		else: state_machine.change_state("idlestate")
	
func physics_update(delta: float):
	pass
	
func handle_input(event: InputEvent):
	pass
