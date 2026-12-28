
extends Node
class_name AudioQueue_Array_gpt

signal queue_audio_finished(index: int)

@export var audiolist: Array[AudioStream] = []

enum AudioBusName {
	Sfx,
	Music,
	Voice
}

@export var audio_bus_array: Array[AudioBusName] = []

var audio_stream_player: AudioStreamPlayer
var playing_index: int = -1


func _ready() -> void:
	create_audiostreamplayer()


func create_audiostreamplayer() -> void:
	if audio_stream_player == null:
		audio_stream_player = AudioStreamPlayer.new()
		audio_stream_player.name = "AudioStreamPlayer"
		add_child(audio_stream_player)

		audio_stream_player.finished.connect(
			_on_audio_stream_finished
		)


# Starts the audio belonging to a particular sprite index.
# Returns false if there is no audio assigned to that index.
func play_for_index(index: int) -> bool:
	stop()

	if index < 0 or index >= audiolist.size():
		return false

	var selected_stream: AudioStream = audiolist[index]

	if selected_stream == null:
		return false

	audio_stream_player.stream = selected_stream

	# Always reset the bus so the previous sprite's bus
	# doesn't accidentally carry over.
	audio_stream_player.bus = &"Master"

	if index < audio_bus_array.size():
		var selected_bus := audio_bus_enum_to_string(
			audio_bus_array[index]
		)

		if AudioServer.get_bus_index(selected_bus) != -1:
			audio_stream_player.bus = selected_bus
		else:
			push_warning(
				"Audio bus does not exist: " + str(selected_bus)
			)

	playing_index = index
	audio_stream_player.play()

	return true


func stop() -> void:
	playing_index = -1

	if is_instance_valid(audio_stream_player):
		audio_stream_player.stop()


func _on_audio_stream_finished() -> void:
	var finished_index := playing_index

	playing_index = -1

	if finished_index != -1:
		queue_audio_finished.emit(finished_index)


func audio_bus_enum_to_string(selected_audiobus: int) -> StringName:
	match selected_audiobus:
		AudioBusName.Sfx:
			return &"Sfx"

		AudioBusName.Music:
			return &"Music"

		AudioBusName.Voice:
			return &"Voice"

	return &"Master"
