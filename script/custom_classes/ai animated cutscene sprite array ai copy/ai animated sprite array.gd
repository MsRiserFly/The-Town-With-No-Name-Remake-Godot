extends AnimatedCutsceneSprite2D_base
class_name AnimatedCutsceneSprite2D_sprite_array_gpt

signal sprite_array_finished


@export_file("*.tscn") var next_scene_path : String

@export var sprite_array: Array[SpriteFrames] = []

# Each index determines whether its SpriteFrames should loop.
@export var sprite_loop_array: Array[bool] = []

var _current_sprite_loops_until_audio := false
# Optional audio components.
# AudioQueue has priority over the regular AudioStreamPlayer.
@export var audio_queue: AudioQueue_Array_gpt
@export var audio_stream_player: AudioStreamPlayer


var index_sprite_array: int = 0


enum ActiveAudioSource {
	NONE,
	QUEUE,
	DIRECT
}


var _active_audio_source: int = ActiveAudioSource.NONE

var _animation_finished: bool = false
var _audio_finished: bool = true

var _is_advancing: bool = false
var _sequence_finished: bool = false


func _ready() -> void:
	super()

	_find_audio_nodes()

	# Avoid connecting the same animation callback twice.
	# The base class may already have connected this method.
	if not animation_finished.is_connected(_on_animation_finished):
		animation_finished.connect(_on_animation_finished)

	if not sprite_array_finished.is_connected(_on_sprite_array_finished):
		sprite_array_finished.connect(_on_sprite_array_finished)

	# Listen for AudioQueue completion.
	if is_instance_valid(audio_queue):
		if not audio_queue.queue_audio_finished.is_connected(_on_audio_queue_finished):
			audio_queue.queue_audio_finished.connect(_on_audio_queue_finished)

	# Listen for regular AudioStreamPlayer completion.
	if is_instance_valid(audio_stream_player):
		if not audio_stream_player.finished.is_connected(_on_direct_audio_finished):
			audio_stream_player.finished.connect(_on_direct_audio_finished)

	if sprite_array.is_empty():
		push_error("Sprite array is empty!")
		return

	if sprite_loop_array.size() < sprite_array.size():
		push_warning(
			"sprite_loop_array has fewer entries than sprite_array. Missing entries will default to false."
		)

	_start_current_sprite()


# Automatically finds optional audio nodes among direct children.
func _find_audio_nodes() -> void:
	for child in get_children():

		if audio_queue == null and child is AudioQueue_Array_gpt:
			audio_queue = child as AudioQueue_Array_gpt

		elif audio_stream_player == null and child is AudioStreamPlayer:
			audio_stream_player = child as AudioStreamPlayer


# Starts the current SpriteFrames.

func _start_current_sprite() -> void:
	var has_audio := _play_audio_for_current_sprite()
	_is_advancing = false

	_animation_finished = false
	_audio_finished = not has_audio

	_active_audio_source = ActiveAudioSource.NONE

	var loop_requested := false
	
	if index_sprite_array < sprite_loop_array.size():
		loop_requested = sprite_loop_array[index_sprite_array]

	# Loop only makes sense when there is an audio to wait for.
	_current_sprite_loops_until_audio = loop_requested and has_audio
	var source_frames: SpriteFrames = sprite_array[index_sprite_array]

	if source_frames == null:
		push_warning("SpriteFrames is empty at index: " + str(index_sprite_array))

		_animation_finished = true
		_try_advance()

		return

	# Duplicate the resource so changing its loop mode here
	# doesn't modify the original SpriteFrames resource.
	sprite_frames = source_frames.duplicate() as SpriteFrames

	if not _configure_current_spriteframes():
		push_warning("SpriteFrames has no animations at index: " + str(index_sprite_array))

		_animation_finished = true
		_try_advance()

		return

	play()

	_play_audio_for_current_sprite()


# Configures the current SpriteFrames.
func _configure_current_spriteframes() -> bool:
	if sprite_frames == null:
		return false

	var animation_names := sprite_frames.get_animation_names()

	if animation_names.is_empty():
		return false

	# Use the first animation in this SpriteFrames resource.
	animation = StringName(animation_names[0])

	# Get the loop setting for the current index.
	#var should_loop := false
	var loop_mode := SpriteFrames.LOOP_NONE

	#if index_sprite_array < sprite_loop_array.size():
	#	should_loop = sprite_loop_array[index_sprite_array]
		
	if _current_sprite_loops_until_audio:
		loop_mode = SpriteFrames.LOOP_LINEAR
	#var loop_mode := SpriteFrames.LOOP_LINEAR if should_loop else SpriteFrames.LOOP_NONE

	sprite_frames.set_animation_loop_mode(animation, loop_mode)

	_fit_frame_size_to_viewport(sprite_frames)

	return true


# AudioQueue has priority.
# If it has no audio for the current index, use the direct player instead.
func _play_audio_for_current_sprite() -> bool:
	_audio_finished = true
	_active_audio_source = ActiveAudioSource.NONE

	# First priority: AudioQueue_Array_gpt.
	if is_instance_valid(audio_queue):

		if audio_queue.play_for_index(index_sprite_array):

			if is_instance_valid(audio_stream_player):
				audio_stream_player.stop()

			_active_audio_source = ActiveAudioSource.QUEUE
			_audio_finished = false

			return true

	# Second priority: regular AudioStreamPlayer.
	if is_instance_valid(audio_stream_player):

		if audio_stream_player.stream != null:

			audio_stream_player.stop()
			audio_stream_player.play()

			_active_audio_source = ActiveAudioSource.DIRECT
			_audio_finished = false
			
			return true
	
	return false
	
# Called when the current SpriteFrames animation finishes.
func _on_animation_finished() -> void:
	if _sequence_finished:
		return

	_animation_finished = true

	_try_advance()


# Called when AudioQueue_Array_gpt finishes its current audio.
func _on_audio_queue_finished(finished_index: int) -> void:
	if _active_audio_source != ActiveAudioSource.QUEUE:
		return

	if finished_index != index_sprite_array:
		return

	_active_audio_source = ActiveAudioSource.NONE

	_audio_finished = true

	_try_advance()


# Called when the regular AudioStreamPlayer finishes its audio.
func _on_direct_audio_finished() -> void:
	if _active_audio_source != ActiveAudioSource.DIRECT:
		return

	_active_audio_source = ActiveAudioSource.NONE

	_audio_finished = true

	_try_advance()


# The central condition:
# Advance only when BOTH animation and audio are finished.
func _try_advance() -> void:
	if _sequence_finished or _is_advancing:
		return

	# Loop mode:
	# Only wait for audio to finish.
	if _current_sprite_loops_until_audio:
		if _audio_finished:
			_advance_to_next()
	#if _animation_finished and _audio_finished:
	#	_advance_to_next()

	# Non-loop mode:
	# Wait for both animation and audio.
	else:
		if _animation_finished and _audio_finished:
			_advance_to_next()

func _advance_to_next() -> void:
	if _sequence_finished:
		return

	_is_advancing = true

	_stop_active_audio()

	if index_sprite_array + 1 < sprite_array.size():

		index_sprite_array += 1

		_start_current_sprite()

	else:

		_sequence_finished = true

		sprite_array_finished.emit()


func _stop_active_audio() -> void:
	match _active_audio_source:

		ActiveAudioSource.QUEUE:
			if is_instance_valid(audio_queue):
				audio_queue.stop()

		ActiveAudioSource.DIRECT:
			if is_instance_valid(audio_stream_player):
				audio_stream_player.stop()

	_active_audio_source = ActiveAudioSource.NONE


# Pressing ui_accept skips the current sprite and its audio.
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		_skip_current_sprite()


func _skip_current_sprite() -> void:
	if _sequence_finished:
		return

	_stop_active_audio()

	_animation_finished = true
	_audio_finished = true

	_try_advance()


func _on_sprite_array_finished() -> void:
	if next_scene_path.is_empty():
		push_error("There is no next scene path! Game cannot progress.")
		return

	var error := get_tree().change_scene_to_file(next_scene_path)

	if error != OK:
		push_error("Failed to change scene: " + next_scene_path)
