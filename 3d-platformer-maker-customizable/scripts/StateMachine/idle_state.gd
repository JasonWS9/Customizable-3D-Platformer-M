extends State

class_name IdleState

func enter():
	player.animation_player.play("Idle")

func update(delta: float):
	if player.jumpbuffertimer.time_left > 0 and player.is_on_floor():
		state_machine.change_state("jumpstate")
	elif (player.direction):
		state_machine.change_state("walkstate")
	if player.velocity.y < -0.1 and !player.is_on_floor():
		state_machine.change_state("fallstate")
	
	if Input.is_action_pressed("crouch"):
		state_machine.change_state("crouchstate")

func physics_update(delta: float):
	pass
	
func handle_input(event: InputEvent):
	pass
