extends Resource

class_name PlayerData

#region Variables
@export_group("Movement")
@export var default_speed: float = 8
@export var crouching_speed: float = 2.5
@export var acceleration: float = 10
@export var deceleration: float = 12
@export var air_acceleration: float = 8
@export var air_deceleration: float = 4

@export_group("Jump")
@export var jump_height: float = 2
@export var double_jump_height: float = 3
@export var triple_jump_height: float = 5
@export var jump_peak_threshold: float = 0.2

@export_group("Long Jump")
@export var long_jump_height: float = 2.0
@export var long_jump_velocity: float = 15.0
@export var can_move_during_longjump: bool = false

@export_group("Backflip")
@export var backflip_height: float = 4.0
@export var backflip_velocity: float = 1.5
@export var can_move_during_backflip: bool = false

@export_group("Wall Jump")
@export var wall_jump_height: float = 4
@export var wall_jump_velocity: float = 3

@export_group("Other Jumps")
@export var spin_height: float = 2

@export_group("Dive")
@export var dive_velocity: Vector2

@export_group("Camera")
@export var camera_sensitivity = 0.5
@export var cam_fov: float = 75.0
@export_range(-90.0, 0, 1, "radians_as_degrees") var min_camera_vertical: float = -PI/2
@export_range(0, 90.0, 1, "radians_as_degrees") var max_camera_vertical: float = PI/4
@export var camera_lerp_power = 6
@export var default_camera_zoom = 5

@export_group("Gravity")
@export var default_gravity: float = 14
@export var falling_gravity: float = 20
@export var jump_peak_gravity: float = 6
@export var wall_hug_gravity: float = 2

#endregion
