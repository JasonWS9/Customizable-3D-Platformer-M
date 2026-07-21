extends Node

#Class name is PlayerData

var disable_movement = false

@export_group("Movement")
@export var speed: float
@export var deceleration: float

@export_group("Jump")
var enable_double_jump: bool = true
@export var jump_velocity: float
@export var double_jump_velocity: float
@export var triple_jump_velocity: float

@export_group("Camera")
@export var sens_horizontal = 0.5
@export var sens_vertical = 0.4

@export_group("Gravity")
@export var default_gravity: float
@export var falling_gravity: float
