extends State

class_name BackFlipState


func enter():
	PlayerData.disable_movement = true
	
	#finds the direction the player is facing away from
	var backwards_dir = -player.visuals.global_transform.basis.z
	
	player.velocity.y = sqrt(2.0 * player.backflip_velocity.y * player.gravity)
	player.velocity.x = player.backflip_velocity.x * backwards_dir.x
	player.velocity.z = player.backflip_velocity.x * backwards_dir.z
	player.animation_player.play_backwards("Jump3")


func exit():
	PlayerData.disable_movement = false

func update(delta: float):
	if player.velocity.y < -0.1 and !player.is_on_floor():
		state_machine.change_state("fallstate")
	
func physics_update(delta: float):
	pass
