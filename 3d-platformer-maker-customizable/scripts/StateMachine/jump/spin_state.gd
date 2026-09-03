extends State

class_name SpinState

func enter():
	
	player.jump_count = 0
	
	player.animation_player.play("Attack1")
	
	if !player.is_on_floor():	
		player.velocity.y = sqrt(2.0 * player_data.spin_height * player.gravity)
		player.velocity.x = 0
		player.velocity.z = 0
	#GameManager.disable_rotation = true
	
func exit():
	#GameManager.disable_rotation = false
	player.gravity = player_data.default_gravity

func update(_delta: float):
	if Input.is_action_just_pressed("dive"):
		state_machine.change_state("divestate")	
	if player.velocity.y < -0.1 and !player.is_on_floor() and !player.animation_player.is_playing():
		state_machine.change_state("fallstate")

	if player.is_touching_wall() and !player.is_on_floor() and !player.animation_player.is_playing():
		state_machine.change_state("wallhugstate")	
		
	if player.is_on_floor() and !player.animation_player.is_playing():
		if player.direction:
			state_machine.change_state("walkstate")
		else: state_machine.change_state("idlestate")	
	
func physics_update(_delta: float):
	pass
