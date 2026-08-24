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
@export var speed: float = 3
@export var acceleration: float
@export var deceleration: float
@export var air_acceleration: float
@export var air_deceleration: float

@export_group("Jump")
var jump_count: int
var was_on_floor = true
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

func _ready() -> void:
	state_machine.start_state_machine()
	#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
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

	#print_debug(jump_count)
	print_debug(velocity)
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
	
	var grounded_velocity = Vector3(velocity.x, 0, velocity.z)
	
	if direction:
		if !PlayerData.disable_movement:
			visuals.look_at(position - direction)
				
			if is_on_floor():
				grounded_velocity = grounded_velocity.move_toward(direction * speed, acceleration * delta)
			else:
				grounded_velocity = grounded_velocity.move_toward(direction * speed, air_acceleration * delta)			
	else:
		if is_on_floor():
			grounded_velocity = grounded_velocity.move_toward(direction * speed, deceleration * delta)
		else:
			grounded_velocity = grounded_velocity.move_toward(direction * speed, air_deceleration * delta)

	velocity.x = grounded_velocity.x
	velocity.z = grounded_velocity.z

	move_and_slide()

func _on_doublejumptimer_timeout() -> void:
	if is_on_floor():
		jump_count = 0
