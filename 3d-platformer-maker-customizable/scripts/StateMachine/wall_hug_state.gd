extends State

class_name WallHugState

func enter():
	player.animation_player.play("WallSlide")
	GameManager.disable_movement = true
	player.velocity.x *= 0.2
	player.velocity.z *= 0.2
	
func exit():
	player.gravity = player_data.default_gravity
	GameManager.disable_movement = false

	pass
	
func update(_delta: float):
	if player.is_on_floor():
		if player.direction:
			state_machine.change_state("walkstate")
		else: state_machine.change_state("idlestate")
	if !player.is_touching_wall() and !player.is_on_floor():
		state_machine.change_state("fallstate")
		pass
	if player.jumpbuffertimer.time_left > 0 and player.is_touching_wall():
		state_machine.change_state("walljumpstate")
			
func physics_update(_delta: float):
	if player.velocity.y < -0.1:
		player.gravity = player_data.wall_hug_gravity
	else:
		player.gravity = player_data.default_gravity
