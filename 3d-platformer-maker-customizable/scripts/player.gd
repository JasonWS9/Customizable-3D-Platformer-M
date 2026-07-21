extends CharacterBody3D

class_name Player

@onready var cameramount: Node3D = $cameramount
@onready var visuals: Node3D = $visuals
@onready var state_machine: StateMachine = $StateMachine
@onready var jumpbuffertimer: Timer = $jumpbuffertimer
@onready var doublejumptimer: Timer = $doublejumptimer

@export_group("Movement")
@export var speed: float = 3
@export var deceleration: float

@export_group("Jump")
var jump_count: int
var was_on_floor = true
@export var jump_velocity: float
@export var double_jump_velocity: float
@export var triple_jump_velocity: float

@export_group("Camera")
@export var sens_horizontal = 0.5
@export var sens_vertical = 0.4

@export_group("Gravity")
var gravity : float
@export var default_gravity: float
@export var falling_gravity: float

var direction: Vector3

func _ready() -> void:
	state_machine.start_state_machine()
	#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	gravity = default_gravity

func _input(event: InputEvent):
	if event is InputEventMouseMotion and !PlayerData.disable_movement:
		# rotates the camera based on mouse input
		rotate_y(deg_to_rad(-event.relative.x * sens_horizontal)) #player horizontally
		cameramount.rotate_x(deg_to_rad(-event.relative.y * sens_vertical)) #camera mount vertically
		# rotates visuals in opposite direction to stop character from spinning in place
		visuals.rotate_y(deg_to_rad(event.relative.x * sens_horizontal))
		

func _physics_process(delta: float) -> void:

	#print_debug(jump_count)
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
	if direction and !PlayerData.disable_movement:
		visuals.look_at(position + direction)
			
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		#Slows the player down without input
		velocity.x = move_toward(velocity.x, 0, deceleration)
		velocity.z = move_toward(velocity.z, 0, deceleration)
		
	move_and_slide()

func _on_doublejumptimer_timeout() -> void:
	if is_on_floor():
		jump_count = 0
