extends State

class_name WalkState

func enter():
	player.animation_player.play("Run")
	pass
	
func update(_delta: float):
	
	if Input.is_action_just_pressed("spin"):
		state_machine.change_state("spinstate")	
	if Input.is_action_just_pressed("dive"):
		state_machine.change_state("divestate")		
	if !player.direction:
		state_machine.change_state("idlestate")
	if player.jumpbuffertimer.time_left > 0 and player.is_on_floor():
		state_machine.change_state("jumpstate")
	if Input.is_action_pressed("crouch"):
		state_machine.change_state("crouchstate")
func physics_update(_delta: float):
	pass
