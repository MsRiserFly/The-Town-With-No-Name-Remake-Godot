extends VideoStreamPlayer
class_name BadApple_Stream_Player

@export_range(0,250,0.001) var start_from : float
enum Transparent_Mode {INSIDE_EMPTY, OUTSIDE_EMPTY, WHITE_PART_TRANSPARENT, BLACK_PART_TRANSPARENT}
@export var current_transparent_mode : Transparent_Mode = Transparent_Mode.INSIDE_EMPTY
var video_material: CanvasItemMaterial

const SETTINGS_PATH := "user://bad apple setting.tres"
var player_settings: BadAppleSetting

## Experimental section ((UNUSED))
#@export var blend_timeline : Array[Vector3] = [
#	Vector3(0.0, 10.0, CanvasItemMaterial.BLEND_MODE_SUB),
#	Vector3(14.8, 16.0, CanvasItemMaterial.BLEND_MODE_MUL),
#	Vector3(27.0, 29.0, CanvasItemMaterial.BLEND_MODE_SUB),
#	Vector3(42.1, 43.0, CanvasItemMaterial.BLEND_MODE_MUL),
#
#	Vector3(58.373, 60.0, CanvasItemMaterial.BLEND_MODE_MUL),
#	Vector3(112.6, 113.5, CanvasItemMaterial.BLEND_MODE_SUB),
#
#	Vector3(122.0, 124.0, CanvasItemMaterial.BLEND_MODE_MUL),
#	Vector3(125.7, 129.0, CanvasItemMaterial.BLEND_MODE_SUB),
#
#	Vector3(142.1, 143.0, CanvasItemMaterial.BLEND_MODE_MUL),
#	Vector3(155.0, 158.0, CanvasItemMaterial.BLEND_MODE_SUB),
#
#	Vector3(182.0, 185.0, CanvasItemMaterial.BLEND_MODE_MUL),
#	Vector3(203.1, 206.0, CanvasItemMaterial.BLEND_MODE_SUB),
#
#	Vector3(209.0, 212.0, CanvasItemMaterial.BLEND_MODE_MUL),
#	Vector3(215.4, 216.0, CanvasItemMaterial.BLEND_MODE_SUB)
#]


func _ready() -> void:
	
	var custom_stream_path: String
	if not custom_stream_path.is_empty():

		var custom_stream := ResourceLoader.load(
			custom_stream_path
		) as VideoStream

		if custom_stream != null:
			stream = custom_stream
		else:
			push_warning(
				"Bad Apple Player: Could not load custom VideoStream: , This means you didnt put your bad apple video in the addon configuration setting"
				+ custom_stream_path
			)

	if stream == null:
		push_error(
			"Bad Apple Player: No video stream assigned!, This means you didnt put your bad apple video in the addon configuration setting"
		)
		print("bad apple player: No video stream Assigned, (you didnt put bad apple video on the BadApple_Player node)")

	var start_position: float = 0

	current_transparent_mode = 0

	if stream == null:
		push_error("bad apple player: No video stream Assigned, (you didnt put bad apple video on the BadApple_Player node)")
		print("bad apple player: No video stream Assigned, (you didnt put bad apple video on the BadApple_Player node)\n Go to Project Setting bad apple player and select your bad apple video there")
	
	#stream_position = start_from
	
	
	autoplay = true
	expand = true
	z_index = 100
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	#unused verification of material
	#if material == null:
	#	material = CanvasItemMaterial.new()
	if not (material is CanvasItemMaterial):
		material = CanvasItemMaterial.new()
	material.set('light_mode',1)

	if start_position > 0.0:
		stream_position = start_position

	#match current_transparent_mode:
	#	Transparent_Mode.WHITE_PART_TRANSPARENT:
	#		white_part_transparent()
	#	Transparent_Mode.BLACK_PART_TRANSPARENT:
	#		black_part_transparent()
	
	
func _process(delta: float) -> void:
	#if stream_position != stream_position:
	#unused code tried to make it so it doesnt print same stream_position but didnt succeed
	#print(stream_position)
	if stream == null:
		return

	match current_transparent_mode:
		Transparent_Mode.INSIDE_EMPTY:
			empty_inside()
		Transparent_Mode.OUTSIDE_EMPTY:
			empty_outside()
		Transparent_Mode.WHITE_PART_TRANSPARENT:
			white_part_transparent()
		Transparent_Mode.BLACK_PART_TRANSPARENT:
			black_part_transparent()
	
func empty_inside():

	if stream_position >= 0 and stream_position <= 14.700:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
			
	elif stream_position >= 14.800 and stream_position <= 26.9:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
	
	elif stream_position >= 27 and stream_position <= 42:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
		
	elif stream_position >= 42.100 and stream_position <= 57.9:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
	
	#elif stream_position >= 56 and stream_position <= 57.500:
	#	if not material.get('blend_mode') == 2:
	#		material.set('blend_mode',2)
	
	
	elif stream_position >= 58.373 and stream_position <= 112:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
	
	elif stream_position >= 112.6 and stream_position <= 121:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
	
	
	elif stream_position >= 122 and stream_position <= 124:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)

	elif stream_position >= 125.7 and stream_position <= 142:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)

	elif stream_position >= 142.1 and stream_position <= 154:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)


	elif stream_position >= 155 and stream_position <= 181:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)


	elif stream_position >= 182 and stream_position <= 203:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)


	elif stream_position >= 203.1 and stream_position <= 208:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)

	elif stream_position >= 209 and stream_position <= 214:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)

	elif stream_position >= 215.4 and stream_position <= 216:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)


func empty_outside():
	
	if stream_position >= 0 and stream_position <= 14.7:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
		
	elif stream_position >= 14.800 and stream_position <= 26:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
	
	elif stream_position >= 27 and stream_position <= 41:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
		
	elif stream_position >= 42.100 and stream_position <= 58:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
	
	#elif stream_position >= 56 and stream_position <= 57.500:
	#	if not material.get('blend_mode') == 2:
	#		material.set('blend_mode',2)
	
	
	elif stream_position >= 58.373 and stream_position <= 111:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
	
	elif stream_position >= 112.6 and stream_position <= 121:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
	
	
	elif stream_position >= 122 and stream_position <= 124:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)

	elif stream_position >= 125.7 and stream_position <= 141:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)

	elif stream_position >= 142.1 and stream_position <= 154:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)


	elif stream_position >= 155 and stream_position <= 181:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)


	elif stream_position >= 182 and stream_position <= 202:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)


	elif stream_position >= 203.1 and stream_position <= 208:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)

	elif stream_position >= 209 and stream_position <= 214:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)

	elif stream_position >= 215.4 and stream_position <= 216:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)

func white_part_transparent() -> void:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
	
func black_part_transparent() -> void:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)

func _load_player_settings() -> void:

	if FileAccess.file_exists(SETTINGS_PATH):

		var loaded_resource := ResourceLoader.load(
			SETTINGS_PATH
		)

		if loaded_resource is BadAppleSetting:
			player_settings = loaded_resource


	if player_settings == null:

		player_settings = BadAppleSetting.new()

		#save_player_settings()


#func save_player_settings() -> void:
#
#	if player_settings == null:
#		return
#
#	var error := ResourceSaver.save(
#		player_settings,
#		SETTINGS_PATH
#	)
#
#	if error != OK:
#
#		push_error(
#			"Bad Apple Player: Could not save settings. Error: %s"
#			% error
#		)

func get_selected_video_file() -> String:
	return player_settings.selected_video_file


func get_transparency_mode() -> int:
	return player_settings.transparency_mode


func set_transparency_mode(value: int) -> void:

	player_settings.transparency_mode = clampi(value, 0, 3)

	#_apply_transparency_mode()

	#save_player_settings()


func get_start_from_setting() -> float:
	return player_settings.start_from


func set_start_from_setting(value: float) -> void:

	player_settings.start_from = clampf(value, 0.0, 250.0)

	#save_player_settings()


func get_loop_setting() -> bool:
	return player_settings.loop


func set_loop_setting(value: bool) -> void:

	player_settings.loop = value

	loop = value

	#save_player_settings()


func get_volume_db_setting() -> float:
	return player_settings.volume_db


func set_volume_db_setting(value: float) -> void:

	player_settings.volume_db = clampf(value, -80.0, 0.0)

	volume_db = player_settings.volume_db

	#save_player_settings()

func _apply_transparency_mode() -> void:

	if video_material == null:
		return

	match player_settings.transparency_mode:

		Transparent_Mode.INSIDE_EMPTY:
			empty_inside()

		Transparent_Mode.OUTSIDE_EMPTY:
			empty_outside()

		Transparent_Mode.WHITE_PART_TRANSPARENT:
			white_part_transparent()

		Transparent_Mode.BLACK_PART_TRANSPARENT:
			black_part_transparent()
