extends State

class_name JumpState

var max_jumps: int = 2
var jump_height: float

func enter():
	
	player.jumpbuffertimer.stop()
	
	if player.jump_count > max_jumps:
		player.jump_count = 0
	
	if player.jump_count == 0:
		jump_height = player_data.jump_height
		player.animation_player.play("Jump")
		player.jump_count = 1
		
	elif player.jump_count == 1:
		jump_height = player_data.double_jump_height
		player.animation_player.play("Jump2")
		player.jump_count = 2
		
	elif player.jump_count == 2: 
		if abs(player.grounded_velocity.length()) > 4:
			jump_height = player_data.triple_jump_height
			player.animation_player.play("Jump3")
			player.jump_count = 0
		else:
			jump_height = player_data.jump_height
			player.animation_player.play("Jump")
			player.jump_count = 1
		
	player.velocity.y = sqrt(2.0 * jump_height * player.gravity)

func update(_delta: float):
	
	if Input.is_action_just_pressed("spin"):
		state_machine.change_state("spinstate")
	
	if Input.is_action_just_pressed("dive"):
		state_machine.change_state("divestate")
	
	if Input.is_action_just_released("jump") and jump_height != player_data.triple_jump_height:
		player.velocity.y *= 0.5
	
	if player.velocity.y > -player_data.jump_peak_threshold and player.velocity.y < player_data.jump_peak_threshold:
		state_machine.change_state("jumppeakstate")
	if player.velocity.y < -0.1 and !player.is_on_floor():
		state_machine.change_state("fallstate")
	if player.is_touching_wall() and !player.is_on_floor():
		state_machine.change_state("wallhugstate")
		
