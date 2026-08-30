extends State

class_name BackFlipState

var backwards_dir

func enter():
	if !player.can_move_during_backflip:
		PlayerData.disable_movement = true
	
	#finds the direction the player is facing away from
	backwards_dir = -player.visuals.global_transform.basis.z
	player.animation_player.play_backwards("Jump3")
	player.velocity.y = sqrt(2.0 * player.backflip_height * player.gravity)

func exit():
	PlayerData.disable_movement = false

func update(_delta: float):
	#if Input.is_action_just_released("jump"):
		#player.velocity.y *= 0.5
		
	#if player.velocity.y > -player.jump_peak_threshold and player.velocity.y < player.jump_peak_threshold:
		#state_machine.change_state("jumppeakstate")
		
	if player.velocity.y < -0.1 and !player.is_on_floor():
		state_machine.change_state("fallstate")
		
	if player.is_touching_wall() and !player.is_on_floor() and !player.animation_player.is_playing():
		state_machine.change_state("wallhugstate")	
		
func physics_update(_delta: float):
	player.velocity.x = player.backflip_velocity * backwards_dir.x
	player.velocity.z = player.backflip_velocity * backwards_dir.z
	
