extends Node3D

# This script is attached to a base Node3D that acts as the pivot point, which the mouse rotates
# The spring arm extends out from the pivot and retracts when objects block it
# The spring arm's origin never actually moves, so the spring_position sits at its tip so the camera can follow it
# The camera's is being lerped towards the spring_position so that it smoothly zooms

@onready var spring_arm_3d: SpringArm3D = $SpringArm3D

var player: Player

func _ready() -> void:
	player = get_parent()
	spring_arm_3d.spring_length = player.stats.default_camera_zoom

func _process(_delta: float) -> void:
	pass
		
func _unhandled_input(event: InputEvent):
	if event is InputEventMouseMotion and !GameManager.disable_input:
		rotation.y -= event.relative.x * player.stats.camera_sensitivity
		rotation.y = wrapf(rotation.y, 0, TAU) #Keeps rotation between 0 and 360 degrees (TAU is 360 degrees)
		
		rotation.x -= event.relative.y * player.stats.camera_sensitivity
		rotation.x = clamp(rotation.x, player.stats.min_camera_vertical, player.stats.max_camera_vertical)

	if event.is_action_pressed("zoom_in"):
		if spring_arm_3d.spring_length > 1:
			spring_arm_3d.spring_length -= 1
	if event.is_action_pressed("zoom_out"):
		if spring_arm_3d.spring_length < 9:
			spring_arm_3d.spring_length += 1
