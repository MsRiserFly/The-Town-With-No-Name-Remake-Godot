extends AudioStreamPlayer
class_name AudioStreamPlayer_multi_version

@export var audio_amiga_version : AudioStream
@export var audio_dos_version : AudioStream

func _ready() -> void:
	match SettingsAutoload.Version_Type:
		0:
			stream = audio_amiga_version
		1:
			stream = audio_dos_version
	play()
