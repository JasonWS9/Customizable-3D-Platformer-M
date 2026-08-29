extends State

class_name WallHugState

func enter():
	print_debug("entering wallhug state")
	#player.gravity = player.wall_hug_gravity
	player.animation_player.play("WallSlide")
	
func exit():
	player.gravity = player.default_gravity
	pass
	
func update(delta: float):
	if player.is_on_floor():
		if player.direction:
			state_machine.change_state("walkstate")
		else: state_machine.change_state("idlestate")
	if player.is_on_wall():
		#if Input.is_action_just_pressed("jump"):
		#	state_machine.change_state("walljumpstate")
		pass
	elif !player.is_on_floor():
		state_machine.change_state("fallstate")
		
	print_debug(player.velocity.y)
	
func physics_update(delta: float):
	if player.velocity.y < -0.1:
		player.gravity = player.wall_hug_gravity
	
func handle_input(event: InputEvent):
	pass
