extends Node

@export_enum("Uncensored","No Blood","No Death") var Censor_Type : int 

@export_enum("Amiga", "Dos") var Version_Type : int

var saved_setting_path := "user://saved_setting.tres"
func _ready() -> void:
	var saved_setting : SaveSetting
	if ResourceLoader.exists(saved_setting_path, "SaveSetting"):
		if saved_setting is SaveSetting:
			saved_setting = ResourceLoader.load(saved_setting_path, "SaveSetting")
		else:
			saved_setting = SaveSetting.new()
			ResourceSaver.save(saved_setting,saved_setting_path)
	else:
		saved_setting = SaveSetting.new()
		ResourceSaver.save(saved_setting,saved_setting_path)
	
	AudioServer.set_bus_volume_linear(0,saved_setting.master_volume/100)
	AudioServer.set_bus_volume_linear(1,saved_setting.sfx_volume/100)
	AudioServer.set_bus_volume_linear(2,saved_setting.music_volume/100)
	AudioServer.set_bus_volume_linear(3,saved_setting.voice_volume/100)
	SettingsAutoload.Censor_Type = saved_setting.censor_type
	SettingsAutoload.Version_Type = saved_setting.music_sound_effect_version
