extends State

class_name BackFlipState

var backwards_dir

func enter():
	
	player.jump_count = 0
	
	#finds the direction the player is facing away from
	backwards_dir = -player.visuals.global_transform.basis.z
	player.animation_player.play_backwards("Jump3")
	player.velocity.y = sqrt(2.0 * player.backflip_height * player.gravity)
	player.velocity.x = player.backflip_velocity * backwards_dir.x
	player.velocity.z = player.backflip_velocity * backwards_dir.z
	
	if !player.can_move_during_backflip:
		PlayerData.disable_movement = true
		
	PlayerData.disable_rotation = true

func exit():
	PlayerData.disable_movement = false
	PlayerData.disable_rotation = false
	player.gravity = player.default_gravity

func update(_delta: float):
	
	if player.velocity.y < -0.1 and !player.is_on_floor():
		#state_machine.change_state("fallstate")
		player.gravity = player.falling_gravity

	if Input.is_action_just_pressed("dive"):
		state_machine.change_state("divestate")

	if Input.is_action_just_pressed("spin"):
		state_machine.change_state("spinstate")

	if player.is_touching_wall() and !player.is_on_floor() and !player.animation_player.is_playing():
		state_machine.change_state("wallhugstate")	
		
	if player.is_on_floor() and !player.was_on_floor:
		if player.direction:
			state_machine.change_state("walkstate")
		else: state_machine.change_state("idlestate")	
	
func physics_update(_delta: float):
	pass
	
