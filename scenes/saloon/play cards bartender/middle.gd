extends "res://scenes/saloon/play cards bartender/random left middle right.gd"

var audio_stream_player : AudioStreamPlayer
@export var you_win_sfx : AudioStream
@export var you_lose_sfx : AudioStream

func _ready() -> void:
	super()
	audio_stream_player = AudioStreamPlayer.new()
	get_tree().root.add_child.call_deferred(audio_stream_player)
	
	print(next_choiced_scene)
	if next_choiced_scene == card_picked_up_array[0]:
			audio_stream_player.stream = you_lose_sfx
	elif next_choiced_scene == card_picked_up_array[1]:
			audio_stream_player.stream = you_win_sfx
	elif next_choiced_scene == card_picked_up_array[2]:
			audio_stream_player.stream = you_lose_sfx
		
	
	#if next_choiced_scene == 'res://scenes/saloon/play cards bartender/card picked left middle right/card picked left.tscn':
	#	pass
	#elif "":
	#	pass
func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
		_go_to_choiced_scene()
		#if audio_stream_player.stream:
		audio_stream_player.play()
