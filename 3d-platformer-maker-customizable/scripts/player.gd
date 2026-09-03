extends CharacterBody3D

class_name Player

@onready var visuals: Node3D = $visuals
@onready var state_machine: StateMachine = $StateMachine
@onready var jumpbuffertimer: Timer = $jumpbuffertimer
@onready var doublejumptimer: Timer = $doublejumptimer
@onready var animation_player: AnimationPlayer = $"visuals/3DGodotRobot/AnimationPlayer"
@onready var coyotetimetimer: Timer = $coyotetimetimer

@onready var normal_collision: CollisionShape3D = $normal_collision
@onready var crouching_collision: CollisionShape3D = $crouching_collision
@onready var diving_collision: CollisionShape3D = $diving_collision

@onready var wall_cast: ShapeCast3D = $wall_cast
@onready var camera_3d: Camera3D = $spring_arm_pivot/Camera3D

@export var stats: PlayerData


#region Variables

var speed: float
var direction: Vector3
var accel: float
var decel: float
var acceleration_multiplier: float = 1
var deceleration_multiplier: float = 1
var grounded_velocity: Vector3

var jump_count: int
var was_on_floor = true

var gravity : float

var movement_dot = 1

#endregion

func _ready() -> void:
	state_machine.start_state_machine()
	gravity = stats.default_gravity
	speed = stats.default_speed
	crouching_collision.disabled = true
	
	crouching_collision.disabled = true
	diving_collision.disabled = true
		
func _physics_process(delta: float) -> void:

#region debugs
	#if wall_cast.is_colliding():
		#print_debug(wall_cast.get_collider(0))
	#print_debug(gravity)
	#print_debug(jump_count)
	#print_debug(velocity)
#endregion
	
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
	direction = direction.rotated(Vector3.UP, camera_3d.global_rotation.y)
	
	grounded_velocity = Vector3(velocity.x, 0, velocity.z)
	
#region Acceleration & Deceleration	
	if state_machine.current_state != WallHugState:
		if is_on_floor():
			accel = stats.acceleration
			decel = stats.deceleration
		else:
			accel = stats.air_acceleration
			decel = stats.air_deceleration
	
	#Checks if the player is above their normal speed cap and increases deceleration
	if grounded_velocity.length() > speed:
		deceleration_multiplier = 2.5
	else:
		deceleration_multiplier = 1
		
	if grounded_velocity.length() >= 0.1:
		movement_dot = grounded_velocity.normalized().dot(direction)

	if direction:
		if is_on_floor():
			if movement_dot < -0.95:
				acceleration_multiplier = 3
			elif movement_dot < 0.9:
				acceleration_multiplier = 2 + (1 - movement_dot)
			else:
				acceleration_multiplier = 1
		else:
			if movement_dot < -0.95:
				acceleration_multiplier = 2
			elif movement_dot < 0.9:
				acceleration_multiplier = 1 + (1 - movement_dot)
			else:
				acceleration_multiplier = 1	
	else:
		acceleration_multiplier = 1
	
	var final_acceleration = accel * acceleration_multiplier * delta
	var final_deceleration = decel * deceleration_multiplier * delta
#endregion	
	
	if direction and !GameManager.disable_movement:
		if !GameManager.disable_rotation:
			visuals.look_at(position - direction)
		grounded_velocity = grounded_velocity.move_toward(direction * speed, final_acceleration)

	else:
		grounded_velocity = grounded_velocity.move_toward(Vector3.ZERO * speed, final_deceleration)

	velocity.x = grounded_velocity.x
	velocity.z = grounded_velocity.z

	move_and_slide()

func is_touching_wall() -> bool:
	wall_cast.force_shapecast_update()
	return wall_cast.is_colliding()

func _on_doublejumptimer_timeout() -> void:
	if is_on_floor():
		jump_count = 0
