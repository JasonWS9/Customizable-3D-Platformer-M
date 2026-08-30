extends State

class_name CrouchState

var current_speed


func enter():
	player.animation_player.play("Crouch")
	player.normal_collision.disabled = true
	player.crouching_collision.disabled = false
	current_speed = player.speed
	player.speed *= 0.3

	
func update(_delta: float):
	if !Input.is_action_pressed("crouch"):
		if !player.direction:
			state_machine.change_state("idlestate")
		else:
			state_machine.change_state("walkstate")
	if player.jumpbuffertimer.time_left > 0 and player.is_on_floor():
		if player.direction:
			state_machine.change_state("longjumpstate")
		else:
			state_machine.change_state("backflipstate")
	
func physics_update(_delta: float):
	pass
	
func exit():
	player.speed = current_speed
	player.normal_collision.disabled = false
	player.crouching_collision.disabled = true
