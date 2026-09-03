extends Camera3D

@onready var spring_position: Node3D = $"../SpringArm3D/spring_position"

var player: Player
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_owner()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = lerp(position, spring_position.position, delta * player.stats.camera_lerp_power)
