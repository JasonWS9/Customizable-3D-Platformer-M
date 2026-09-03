extends State

class_name DiveState

var forwards_dir

func enter():
	
	player.normal_collision.disabled = true
	player.diving_collision.disabled = false
	
	forwards_dir = player.visuals.global_transform.basis.z

	player.jump_count = 0

	player.velocity.y = player_data.dive_velocity.y

	if state_machine.previous_state is WallJumpState:
		player.velocity.x = player_data.dive_velocity.x * player.direction.x
		player.velocity.z = player_data.dive_velocity.x * player.direction.z
	else:
		player.velocity.x = player_data.dive_velocity.x * forwards_dir.x
		player.velocity.z = player_data.dive_velocity.x * forwards_dir.z	

	player.animation_player.play("Dive")
	
	GameManager.disable_rotation = true
	GameManager.disable_movement = true
	
func exit():
	GameManager.disable_movement = false
	GameManager.disable_rotation = false
	
	player.gravity = player_data.default_gravity
	
	player.normal_collision.disabled = false
	player.crouching_collision.disabled = true
func update(_delta: float):
		
	if Input.is_action_just_pressed("spin"):
		state_machine.change_state("spinstate")
		
	if player.velocity.y < -0.1 and !player.is_on_floor():
		#state_machine.change_state("fallstate")
		player.gravity = player_data.falling_gravity
		
	if player.is_touching_wall() and !player.is_on_floor():
		state_machine.change_state("wallhugstate")
		
	if player.is_on_floor() and Input.is_action_just_pressed("jump"):
		state_machine.change_state("jumpstate")
		
	if player.is_on_floor() and player.grounded_velocity.length() < 0.2:
		await get_tree().create_timer(0.2).timeout
		if player.direction:
			state_machine.change_state("walkstate")
		else: state_machine.change_state("idlestate")
		
func physics_update(_delta: float):
	pass
