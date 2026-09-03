extends Control

@export var speedslider: HSlider
@export var doublejumptoggle: CheckButton

func _ready() -> void:
	#speedslider.value = PlayerData.speed
	#doublejumptoggle.toggle_mode = PlayerData.enable_double_jump
	pass
func _on_speedslider_value_changed(value: float) -> void:
	#PlayerData.speed = speedslider.value
	pass
func _on_check_button_toggled(toggled_on: bool) -> void:
	#if toggled_on:
		#PlayerData.enable_double_jump = true
	#else:
		#PlayerData.enable_double_jump = false
	pass
