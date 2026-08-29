extends CharacterBody3D

class_name Player

@onready var cameramount: Node3D = $cameramount
@onready var visuals: Node3D = $visuals
@onready var state_machine: StateMachine = $StateMachine
@onready var jumpbuffertimer: Timer = $jumpbuffertimer
@onready var doublejumptimer: Timer = $doublejumptimer
@onready var animation_player: AnimationPlayer = $"visuals/3DGodotRobot/AnimationPlayer"

@onready var normal_collision: CollisionShape3D = $normal_collision
@onready var crouching_collision: CollisionShape3D = $crouching_collision

@export_group("Movement")
@export var speed: float = 8
var accel: float
var decel: float
var acceleration_multiplier: float = 1
var deceleration_multiplier: float = 1
@export var acceleration: float = 10
@export var deceleration: float = 12
@export var air_acceleration: float = 8
@export var air_deceleration: float = 4
var grounded_velocity: Vector3

@export_group("Jump")
var jump_count: int
var was_on_floor = true
@export var jump_height: float = 2
@export var double_jump_height: float = 3
@export var triple_jump_height: float = 5
@export var jump_peak_threshold: float = 0.2

@export_group("Other Jumps")
@export var long_jump_height: float = 2.0
@export var long_jump_velocity: float = 15.0
@export var backflip_height: float = 4.0
@export var backflip_velocity: float = 1.5
@export var can_move_during_longjump: bool = false
@export var can_move_during_backflip: bool = false

@export_group("Dive")
@export var dive_velocity: Vector2
@export var can_dive: bool

@export_group("Camera")
@export var sens_horizontal = 0.5
@export var sens_vertical = 0.4
@export var cam_fov: float = 75.0
@export var max_camera_vertical = 40

@export_group("Gravity")
var gravity : float
@export var default_gravity: float
@export var falling_gravity: float
@export var jump_peak_gravity: float
@export var wall_hug_gravity: float

var direction: Vector3

func _ready() -> void:
	state_machine.start_state_machine()
	gravity = default_gravity
	crouching_collision.disabled = true

func _input(event: InputEvent):
	if event is InputEventMouseMotion and !PlayerData.disable_input:
		# rotates the camera based on mouse input
		rotate_y(deg_to_rad(-event.relative.x * sens_horizontal)) #player horizontally
		cameramount.rotate_x(deg_to_rad(-event.relative.y * sens_vertical)) #camera mount vertically
		# rotates visuals in opposite direction to stop character from spinning in place
		visuals.rotate_y(deg_to_rad(event.relative.x * sens_horizontal))
		
func _physics_process(delta: float) -> void:

	#print_debug(gravity)
	#print_debug(jump_count)
	#print_debug(velocity)
	if (Input.is_action_just_pressed("jump")):
		jumpbuffertimer.start()
	
	if not is_on_floor():
		velocity.y -= gravity * delta

	#Checks if the player just landed
	if is_on_floor() and !was_on_floor:
		doublejumptimer.start()
	was_on_floor = is_on_floor()

	var input_dir := Input.get_vector("left", "right", "up", "down")
	direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	grounded_velocity = Vector3(velocity.x, 0, velocity.z)
	
#region Acceleration & Deceleration	
	if state_machine.current_state != WallHugState:
		if is_on_floor():
			accel = acceleration
			decel = deceleration
		else:
			accel = air_acceleration
			decel = air_deceleration
	
	#Checks if the player is above their normal speed cap and increases deceleration
	if grounded_velocity.length() > speed:
		deceleration_multiplier = 2.5
	else:
		deceleration_multiplier = 1
		
	var dot = 1
	if grounded_velocity.length() >= 0.1:
		dot = grounded_velocity.normalized().dot(direction)

	if direction:
		if is_on_floor():
			if dot < -0.95:
				acceleration_multiplier = 3
			elif dot < 0.9:
				acceleration_multiplier = 2 + (1 - dot)
			else:
				acceleration_multiplier = 1
		else:
			if dot < -0.95:
				acceleration_multiplier = 2
			elif dot < 0.9:
				acceleration_multiplier = 1 + (1 - dot)
			else:
				acceleration_multiplier = 1	
	else:
		acceleration_multiplier = 1
	
	var final_acceleration = accel * acceleration_multiplier * delta
	var final_deceleration = decel * deceleration_multiplier * delta
#endregion	
	
	if direction:
		if !PlayerData.disable_movement:
			if state_machine.current_state != WallHugState:
				visuals.look_at(position - direction)
			grounded_velocity = grounded_velocity.move_toward(direction * speed, final_acceleration)

	else:
		grounded_velocity = grounded_velocity.move_toward(direction * speed, final_deceleration)

	velocity.x = grounded_velocity.x
	velocity.z = grounded_velocity.z

	move_and_slide()

func _on_doublejumptimer_timeout() -> void:
	if is_on_floor():
		jump_count = 0
