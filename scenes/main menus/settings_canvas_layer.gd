extends CanvasLayer

var saved_setting:SaveSetting
var saved_setting_path := "user://saved_setting.tres"

@onready var master_h_slider: HSlider = %'master HSlider'
@onready var sfx_h_slider: HSlider = %'sfx HSlider'
@onready var music_h_slider: HSlider = %'Music HSlider'
@onready var voice_h_slider: HSlider = %'voice HSlider'

@onready var censor_option_button: OptionButton = $'Control/MarginContainer/AspectRatioContainer/PanelContainer/VBoxContainer/VSplitContainer/MarginContainer2/VBoxContainer/HBoxContainer/Censor OptionButton'
@onready var version_option_button: OptionButton = $'Control/MarginContainer/AspectRatioContainer/PanelContainer/VBoxContainer/VSplitContainer/MarginContainer2/VBoxContainer/HBoxContainer2/Version OptionButton'

func _on_button_pressed() -> void:
	save_setting()
	#await call_deferred('set_audio_values')
	set_audio_values()
	call_deferred('queue_free')
	

func set_audio_values():
	AudioServer.set_bus_volume_linear(0,master_h_slider.value/100)
	AudioServer.set_bus_volume_linear(1,sfx_h_slider.value/100)
	AudioServer.set_bus_volume_linear(2,music_h_slider.value/100)
	AudioServer.set_bus_volume_linear(3,voice_h_slider.value/100)
	SettingsAutoload.Censor_Type = saved_setting.censor_type
	SettingsAutoload.Version_Type = saved_setting.music_sound_effect_version

func save_setting():
	
	#ResourceSaver.save()
	saved_setting.master_volume = master_h_slider.value

	saved_setting.sfx_volume = sfx_h_slider.value
	
	saved_setting.music_volume = music_h_slider.value
	
	saved_setting.voice_volume = voice_h_slider.value
	
	saved_setting.censor_type = censor_option_button.selected
	
	saved_setting.music_sound_effect_version = version_option_button.selected
	
	ResourceSaver.save(saved_setting,saved_setting_path)
	
func _ready() -> void:
	#var load_saved_setting : SaveSetting = load("user://saved_setting.tres")
	load_saved_setting_func()
	get_tree().paused = true

func load_saved_setting_func():
	if ResourceLoader.exists(saved_setting_path):
		saved_setting = ResourceLoader.load(saved_setting_path)
	else:
		#saved_setting = ResourceLoader.load('res://resource/misc/default save/default_saved_settings.tres')
		saved_setting = SaveSetting.new()
	
	master_h_slider.value =  saved_setting.master_volume 

	sfx_h_slider.value = saved_setting.sfx_volume
	
	music_h_slider.value = saved_setting.music_volume
	
	voice_h_slider.value = saved_setting.voice_volume
	
	censor_option_button.selected = saved_setting.censor_type
	
	version_option_button.selected = saved_setting.music_sound_effect_version

func _exit_tree() -> void:
	get_tree().paused = false


func _on_reset_to_default_pressed() -> void:
	saved_setting = SaveSetting.new()
	ResourceSaver.save(saved_setting,saved_setting_path)
	var duplicated_node : Node = duplicate()
	get_parent().add_child(duplicated_node)
	call_deferred('queue_free')
	get_tree().paused = true
	
