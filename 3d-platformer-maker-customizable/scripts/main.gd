extends Node

@onready var settings_ui: Control = $SettingsUI

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	settings_ui.visible = false
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("open_settings"):
		toggle_settings_ui()

func toggle_settings_ui():
	if settings_ui.visible:
		settings_ui.visible = false
		PlayerData.disable_movement = false
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	else:
		settings_ui.visible = true
		PlayerData.disable_movement = true
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED
