extends Node

class_name StateMachine

@export var initial_state: State

var player: Player
var current_state: State
var previous_state: State
var states: Dictionary = {}

func start_state_machine():
	player = get_parent()
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.state_machine = self
			child.player = player
			child.player_data = player.stats
			
	if initial_state:
		change_state(initial_state.name.to_lower())
			
func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)

	
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)
	
func _input(event: InputEvent) -> void:
	if current_state:
		current_state.handle_input(event)
	
func change_state(new_state_name: String) -> void:
	var new_state = states.get(new_state_name.to_lower())
	
	if new_state == null:
		print_debug("state not found: " + new_state_name)
		return
	
	if current_state:
		previous_state = current_state
		current_state.exit()
	
	current_state = new_state
	
	if current_state:
		current_state.enter()
		print_debug("Entering: " + current_state.to_string())
