extends Area2D
class_name InteractiveExamineArea2D
var audio_stream_player : AudioStreamPlayer

@export var audio_file : AudioStream

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
		if audio_file:
			if audio_stream_player == null:
				audio_stream_player = AudioStreamPlayer.new()
				if not audio_stream_player.is_inside_tree():
					add_child(audio_stream_player)
			audio_stream_player.bus = audio_bus_name
			audio_stream_player.stream = audio_file
			audio_stream_player.play()
