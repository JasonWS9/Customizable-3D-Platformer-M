extends State

class_name WallJumpState

var backwards_dir
var wall_normal

func enter():
	
	player.animation_player.play("walljump")
	player.jump_count = 0
	
	if player.wall_cast.is_colliding():
		wall_normal = player.wall_cast.get_collision_normal(0)
	
	player.velocity.y = sqrt(2.0 * player_data.wall_jump_height * player.gravity)
		
	player.velocity.x = wall_normal.x * player_data.wall_jump_velocity
	player.velocity.z = wall_normal.z * player_data.wall_jump_velocity
	
	GameManager.disable_rotation = true	
	GameManager.disable_movement = true
	await get_tree().create_timer(0.2).timeout
	GameManager.disable_movement = false

	
func exit():
	GameManager.disable_movement = false	
	GameManager.disable_rotation = false
		
func update(_delta: float):
	if Input.is_action_just_pressed("spin"):
		state_machine.change_state("spinstate")
	if Input.is_action_just_pressed("dive"):
		state_machine.change_state("divestate")	
	if Input.is_action_just_released("jump"):
		player.velocity.y *= 0.5
		
	#if player.velocity.y > -player.jump_peak_threshold and player.velocity.y < player.jump_peak_threshold:
		#state_machine.change_state("jumppeakstate")
		
	if player.velocity.y < -0.1 and !player.is_on_floor():
		state_machine.change_state("fallstate")
		
	if player.is_touching_wall() and !player.is_on_floor() and !player.animation_player.is_playing():
		state_machine.change_state("wallhugstate")	
			

		
		
