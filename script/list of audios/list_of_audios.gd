extends Node
class_name AudioQueue_Array
@export var animated_sprite : AnimatedCutsceneSprite2D_sprite_array
@export var audiolist : Array[AudioStream]
var audio_stream_player : AudioStreamPlayer

enum AudioBusName {Sfx, Music, Voice}

@export var audio_bus_array : Array[AudioBusName]
func _ready() -> void:
	create_audiostreamplayer()
	if get_parent():
		if get_parent() is AnimatedCutsceneSprite2D_sprite_array:
			animated_sprite = $'..'
	if not animated_sprite.sprite_frames_changed.is_connected(_on_first_nasty_ned_sprite_frames_changed):
		animated_sprite.sprite_frames_changed.connect(_on_first_nasty_ned_sprite_frames_changed)


func _on_first_nasty_ned_sprite_frames_changed() -> void:
	if not audio_stream_player:
		create_audiostreamplayer()
	
	
	if audiolist.get(animated_sprite.index_sprite_array):
		audio_stream_player.stream = audiolist[animated_sprite.index_sprite_array]
		if audio_bus_array.size() >= audiolist.size():
			audio_stream_player.bus =  audio_bus_enum_to_string(audio_bus_array[animated_sprite.index_sprite_array])
			print(audio_bus_enum_to_string(audio_bus_array[animated_sprite.index_sprite_array]))
		audio_stream_player.play()

func create_audiostreamplayer():
	if audio_stream_player == null:
		audio_stream_player = AudioStreamPlayer.new()
	if not audio_stream_player.is_inside_tree():
		add_child(audio_stream_player)

func audio_bus_enum_to_string(selected_audiobus:int) -> String:
	match selected_audiobus:
		AudioBusName.Sfx:
			return "Sfx"
		AudioBusName.Music:
			return "Music"
		AudioBusName.Voice:
			return "Voice"
	return "Error"
