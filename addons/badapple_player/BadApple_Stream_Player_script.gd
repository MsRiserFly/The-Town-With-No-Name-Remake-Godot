extends VideoStreamPlayer
class_name BadApple_Stream_Player


enum Transparent_Mode {
	INSIDE_EMPTY,
	OUTSIDE_EMPTY,
	WHITE_PART_TRANSPARENT,
	BLACK_PART_TRANSPARENT
}


const VIDEO_DIRECTORY := "user://bad_apple_video"
const VIDEO_FOLDER_NAME := "bad_apple_video"

const SETTINGS_PATH := "user://bad apple setting.tres"

const SETTINGS_MENU_SCRIPT = preload(
	"res://addons/badapple_player/BadApple_Settings_Menu.gd"
)


var player_settings: BadAppleSetting

var video_material: CanvasItemMaterial


# --------------------------------------------------
# INITIALIZATION
# --------------------------------------------------

func _ready() -> void:

	_prepare_video_directory()

	_load_player_settings()

	_configure_player()

	_prepare_video_material()

	_load_initial_video()

	_create_settings_menu()


func _configure_player() -> void:

	autoplay = false
	expand = true

	z_index = 100

	set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _prepare_video_material() -> void:

	if not (material is CanvasItemMaterial):
		material = CanvasItemMaterial.new()

	video_material = material as CanvasItemMaterial

	video_material.set("light_mode", 1)


# --------------------------------------------------
# VIDEO DIRECTORY
# --------------------------------------------------

func _prepare_video_directory() -> void:

	if DirAccess.open(VIDEO_DIRECTORY) != null:
		return

	var absolute_path := OS.get_user_data_dir().path_join(
		VIDEO_FOLDER_NAME
	)

	var error := DirAccess.make_dir_recursive_absolute(
		absolute_path
	)

	if error != OK and DirAccess.open(VIDEO_DIRECTORY) == null:
		push_error(
			"Bad Apple Player: Could not create video directory."
		)


func get_available_video_files() -> PackedStringArray:

	_prepare_video_directory()

	var dir := DirAccess.open(VIDEO_DIRECTORY)

	if dir == null:
		push_error(
			"Bad Apple Player: Could not open video directory."
		)

		return PackedStringArray()

	var ogv_files := PackedStringArray()

	for file_name in dir.get_files():

		if file_name.get_extension().to_lower() == "ogv":
			ogv_files.append(file_name)

	# DirAccess.get_files() already returns alphabetical order.
	return ogv_files


func refresh_video_files() -> PackedStringArray:

	var videos := get_available_video_files()

	if videos.is_empty():
		return videos

	if videos.find(player_settings.selected_video_file) == -1:

		var first_video := videos[0]

		if _load_video_file(first_video):
			player_settings.selected_video_file = first_video
			save_player_settings()

	return videos


# --------------------------------------------------
# PLAYER SETTINGS RESOURCE
# --------------------------------------------------

func _load_player_settings() -> void:

	if FileAccess.file_exists(SETTINGS_PATH):

		var loaded_resource := ResourceLoader.load(
			SETTINGS_PATH
		)

		if loaded_resource is BadAppleSetting:

			player_settings = loaded_resource

		else:

			push_warning(
				"Bad Apple Player: Could not load player settings. Creating new settings."
			)


	if player_settings == null:

		player_settings = BadAppleSetting.new()

		save_player_settings()


func save_player_settings() -> void:

	if player_settings == null:
		return

	var error := ResourceSaver.save(
		player_settings,
		SETTINGS_PATH
	)

	if error != OK:

		push_error(
			"Bad Apple Player: Failed to save player settings. Error: %s"
			% error
		)


# --------------------------------------------------
# INITIAL VIDEO LOADING
# --------------------------------------------------
func _load_initial_video() -> void:

	var videos := get_available_video_files()

	if videos.is_empty():

		if stream != null:
			_apply_current_playback_settings()
			_apply_transparency_mode()
		else:
			push_warning(
				"Bad Apple Player: No OGV files found in user://bad_apple_video/"
			)

		return


	var selected_file := player_settings.selected_video_file

	if selected_file.is_empty() or videos.find(selected_file) == -1:

		selected_file = videos[0]

		player_settings.selected_video_file = selected_file

		save_player_settings()


	_load_video_file(selected_file)

func _load_video_file(file_name: String) -> bool:

	var available_files := get_available_video_files()

	if available_files.find(file_name) == -1:

		push_warning(
			"Bad Apple Player: Selected video was not found: " + file_name
		)

		return false


	var absolute_path := OS.get_user_data_dir().path_join(
		VIDEO_FOLDER_NAME
	).path_join(file_name)


	if not FileAccess.file_exists(absolute_path):

		push_warning(
			"Bad Apple Player: Video file does not exist: " + absolute_path
		)

		return false


	var video := VideoStreamTheora.new()

	video.file = absolute_path

	# Stop the previous video before replacing its stream.
	stop()

	stream = video

	_apply_current_playback_settings()
	_apply_transparency_mode()

	return true


func select_video_file(file_name: String) -> bool:

	if not _load_video_file(file_name):
		return false

	player_settings.selected_video_file = file_name

	save_player_settings()

	return true

func _apply_current_playback_settings() -> void:

	if player_settings == null or stream == null:
		return

	loop = player_settings.loop

	volume_db = clampf(
		player_settings.volume_db,
		-80.0,
		0.0
	)

# --------------------------------------------------
# SETTINGS ACCESSORS
# Used by the in-game settings menu.
# --------------------------------------------------

func get_selected_video_file() -> String:

	return player_settings.selected_video_file


func get_transparency_mode() -> int:

	return player_settings.transparency_mode


func set_transparency_mode(value: int) -> void:

	player_settings.transparency_mode = clampi(
		value,
		0,
		3
	)

	_apply_transparency_mode()

	save_player_settings()


func get_start_from_setting() -> float:

	return player_settings.start_from


func set_start_from_setting(value: float) -> void:

	player_settings.start_from = clampf(
		value,
		0.0,
		250.0
	)

	save_player_settings()


func get_loop_setting() -> bool:

	return player_settings.loop


func set_loop_setting(value: bool) -> void:

	player_settings.loop = value

	loop = value

	save_player_settings()


func get_volume_db_setting() -> float:

	return player_settings.volume_db


func set_volume_db_setting(value: float) -> void:

	player_settings.volume_db = clampf(
		value,
		-80.0,
		0.0
	)

	volume_db = player_settings.volume_db

	save_player_settings()


# --------------------------------------------------
# SETTINGS MENU
# --------------------------------------------------

func _create_settings_menu() -> void:

	var settings_menu = SETTINGS_MENU_SCRIPT.new()

	settings_menu.name = "BadAppleSettingsMenu"

	add_child(settings_menu)

	settings_menu.call("setup", self)


# --------------------------------------------------
# TRANSPARENCY
# --------------------------------------------------
# --------------------------------------------------
# MANUAL VIDEO PLAYBACK
# --------------------------------------------------

func start_video() -> void:

	if stream == null:

		push_warning(
			"Bad Apple Player: Cannot play video because no stream is assigned."
		)

		return

	if is_playing():
		return

	_apply_current_playback_settings()

	# Start playback first.
	play()

	# Apply the player's configured starting position.
	var start_position := clampf(
		player_settings.start_from,
		0.0,
		250.0
	)

	if start_position > 0.0:
		stream_position = start_position


func stop_video() -> void:

	if is_playing():
		stop()


func has_video() -> bool:

	return stream != null


func is_video_playing() -> bool:

	return is_playing()

func _process(_delta: float) -> void:

	if stream == null:
		return

	if player_settings == null:
		return

	match player_settings.transparency_mode:

		Transparent_Mode.INSIDE_EMPTY:
			empty_inside()

		Transparent_Mode.OUTSIDE_EMPTY:
			empty_outside()


func _apply_transparency_mode() -> void:

	if video_material == null:
		return

	match player_settings.transparency_mode:

		Transparent_Mode.WHITE_PART_TRANSPARENT:
			white_part_transparent()

		Transparent_Mode.BLACK_PART_TRANSPARENT:
			black_part_transparent()


func empty_inside() -> void:

	if stream_position >= 0 and stream_position <= 10:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 14.800 and stream_position <= 16:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 27 and stream_position <= 29:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 42.100 and stream_position <= 43:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 58.373 and stream_position <= 60:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 112.6 and stream_position <= 113.500:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 122 and stream_position <= 124:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 125.7 and stream_position <= 129:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 142.1 and stream_position <= 143:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 155 and stream_position <= 158:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 182 and stream_position <= 185:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 203.1 and stream_position <= 206:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 209 and stream_position <= 212:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 215.4 and stream_position <= 216:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


func empty_outside() -> void:

	if stream_position >= 0 and stream_position <= 10:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 14.800 and stream_position <= 16:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 27 and stream_position <= 29:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 42.100 and stream_position <= 43:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 58.373 and stream_position <= 60:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 112.6 and stream_position <= 113.500:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 122 and stream_position <= 124:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 125.7 and stream_position <= 129:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 142.1 and stream_position <= 143:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 155 and stream_position <= 158:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 182 and stream_position <= 185:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 203.1 and stream_position <= 206:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


	elif stream_position >= 209 and stream_position <= 212:

		if video_material.get("blend_mode") != 2:
			video_material.set("blend_mode", 2)


	elif stream_position >= 215.4 and stream_position <= 216:

		if video_material.get("blend_mode") != 3:
			video_material.set("blend_mode", 3)


func white_part_transparent() -> void:

	if video_material.get("blend_mode") != 3:
		video_material.set("blend_mode", 3)


func black_part_transparent() -> void:

	if video_material.get("blend_mode") != 2:
		video_material.set("blend_mode", 2)
