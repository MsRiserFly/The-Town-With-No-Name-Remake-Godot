extends CanvasLayer

@onready var master_h_slider: HSlider = %'master HSlider'
@onready var sfx_h_slider: HSlider = %'sfx HSlider'
@onready var music_h_slider: HSlider = %'Music HSlider'
@onready var voice_h_slider: HSlider = %'voice HSlider'

@onready var censor_option_button: OptionButton = $'Control/MarginContainer/AspectRatioContainer/PanelContainer/VBoxContainer/VSplitContainer/MarginContainer2/VBoxContainer/HBoxContainer/Censor OptionButton'
@onready var version_option_button: OptionButton = $'Control/MarginContainer/AspectRatioContainer/PanelContainer/VBoxContainer/VSplitContainer/MarginContainer2/VBoxContainer/HBoxContainer2/Version OptionButton'

func _on_button_pressed() -> void:
	pass # Replace with function body.
