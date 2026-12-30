extends AudioStreamPlayer

@export var audio_array_variation : Array[AudioStream]

func _ready() -> void:
	stream = audio_array_variation.pick_random()
