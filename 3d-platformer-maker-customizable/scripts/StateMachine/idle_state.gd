extends State

class_name IdleState

func enter():
	player.animation_player.play("Idle")

func update(_delta: float):
	
	if Input.is_action_just_pressed("spin"):
		state_machine.change_state("spinstate")
	
	if Input.is_action_just_pressed("dive"):
		state_machine.change_state("divestate")
	
	if player.jumpbuffertimer.time_left > 0 and player.canjump:
		state_machine.change_state("jumpstate")
	elif (player.direction):
		state_machine.change_state("walkstate")
	if player.velocity.y < -0.1 and !player.is_on_floor():
		state_machine.change_state("fallstate")
	
	if Input.is_action_pressed("crouch"):
		state_machine.change_state("crouchstate")

func physics_update(_delta: float):
	pass
