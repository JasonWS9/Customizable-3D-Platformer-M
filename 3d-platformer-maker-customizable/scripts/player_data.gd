extends Node

#Class name is PlayerData

var disable_input = false
var disable_movement = false
var disable_rotation = false


@export_group("Movement")
@export var speed: float = 3
@export var acceleration: float
@export var deceleration: float
@export var air_acceleration: float
@export var air_deceleration: float

@export_group("Jump")
var jump_count: int
var was_on_floor = true
var enable_double_jump = true
@export var jump_height: float
@export var double_jump_height: float
@export var triple_jump_height: float
@export var long_jump_velocity: Vector2
@export var backflip_velocity: Vector2

@export_group("Camera")
@export var sens_horizontal = 0.5
@export var sens_vertical = 0.4
@export var max_camera_vertical = 40

@export_group("Gravity")
var gravity : float
@export var default_gravity: float
@export var falling_gravity: float

var direction: Vector3
