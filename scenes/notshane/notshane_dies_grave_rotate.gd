extends AnimatedCutsceneSprite2D_sprite_array

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var audio_stream_player_2: AudioStreamPlayer = $AudioStreamPlayer2


func _ready() -> void:
	super()
	if not is_connected('frame_changed',_on_frame_changed):
		frame_changed.connect(_on_frame_changed)

func _on_frame_changed():
	if frame == 36:
		audio_stream_player.stop()
		audio_stream_player_2.play()
