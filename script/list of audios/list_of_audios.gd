extends Node
class_name AudioQueue_Array
@export var animated_sprite : AnimatedCutsceneSprite2D_sprite_array
@export var audiolist : Array[AudioStream]
var audio_stream_player : AudioStreamPlayer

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
	
	if audiolist[animated_sprite.index_sprite_array]:
		audio_stream_player.stream = audiolist[animated_sprite.index_sprite_array]
		audio_stream_player.play()

func create_audiostreamplayer():
	if audio_stream_player == null:
		audio_stream_player = AudioStreamPlayer.new()
	if not audio_stream_player.is_inside_tree():
		add_child(audio_stream_player)
