extends HSlider

@onready var audio_stream_player: AudioStreamPlayer = $'..'


func _on_value_changed(value: float) -> void:
	audio_stream_player.volume_linear = value/100
