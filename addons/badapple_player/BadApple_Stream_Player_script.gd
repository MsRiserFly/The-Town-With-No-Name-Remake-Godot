extends VideoStreamPlayer
class_name BadApple_Stream_Player

@export_range(0,250,0.001) var start_from : float
enum Transparent_Mode {INSIDE_EMPTY, OUTSIDE_EMPTY, WHITE_PART_TRANSPARENT, BLACK_PART_TRANSPARENT}
@export var current_transparent_mode : Transparent_Mode = Transparent_Mode.INSIDE_EMPTY
var video_material: CanvasItemMaterial

const SETTINGS_PREFIX = "BadApple_Player/bad_apple_player_preference/"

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
	
	var custom_stream_path: String = ProjectSettings.get_setting(
		SETTINGS_PREFIX + "bad apple video location",
		""
	)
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

	var start_position: float = ProjectSettings.get_setting(
		SETTINGS_PREFIX + "start from", 0.0
	)

	current_transparent_mode = clamp(
		ProjectSettings.get_setting(
			SETTINGS_PREFIX + "transparency mode", 0
		),
		0,
		3,
	)

	if stream == null:
		push_error("bad apple player: No video stream Assigned, (you didnt put bad apple video on the BadApple_Player node)")
		print("bad apple player: No video stream Assigned, (you didnt put bad apple video on the BadApple_Player node)\n Go to Project Setting bad apple player and select your bad apple video there")
	
	stream_position = start_from
	
	loop = 0

	volume_db = 0
	
	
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

	match current_transparent_mode:
		Transparent_Mode.WHITE_PART_TRANSPARENT:
			white_part_transparent()
		Transparent_Mode.BLACK_PART_TRANSPARENT:
			black_part_transparent()
	
	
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
		#Transparent_Mode.WHITE_PART_TRANSPARENT:
		#	white_part_transparent()
		#Transparent_Mode.BLACK_PART_TRANSPARENT:
		#	black_part_transparent()
	
func empty_inside():

	if stream_position >= 0 and stream_position <= 10:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
			
	elif stream_position >= 14.800 and stream_position <= 16:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
	
	elif stream_position >= 27 and stream_position <= 29:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
		
	elif stream_position >= 42.100 and stream_position <= 43:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
	
	#elif stream_position >= 56 and stream_position <= 57.500:
	#	if not material.get('blend_mode') == 2:
	#		material.set('blend_mode',2)
	
	
	elif stream_position >= 58.373 and stream_position <= 60:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
	
	elif stream_position >= 112.6 and stream_position <= 113.500:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
	
	
	elif stream_position >= 122 and stream_position <= 124:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)

	elif stream_position >= 125.7 and stream_position <= 129:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)

	elif stream_position >= 142.1 and stream_position <= 143:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)


	elif stream_position >= 155 and stream_position <= 158:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)


	elif stream_position >= 182 and stream_position <= 185:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)


	elif stream_position >= 203.1 and stream_position <= 206:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)

	elif stream_position >= 209 and stream_position <= 212:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)

	elif stream_position >= 215.4 and stream_position <= 216:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)


func empty_outside():
	
	if stream_position >= 0 and stream_position <= 10:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
		
	elif stream_position >= 14.800 and stream_position <= 16:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
	
	elif stream_position >= 27 and stream_position <= 29:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
		
	elif stream_position >= 42.100 and stream_position <= 43:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
	
	#elif stream_position >= 56 and stream_position <= 57.500:
	#	if not material.get('blend_mode') == 2:
	#		material.set('blend_mode',2)
	
	
	elif stream_position >= 58.373 and stream_position <= 60:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)
	
	elif stream_position >= 112.6 and stream_position <= 113.500:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)
	
	
	elif stream_position >= 122 and stream_position <= 124:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)

	elif stream_position >= 125.7 and stream_position <= 129:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)

	elif stream_position >= 142.1 and stream_position <= 143:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)


	elif stream_position >= 155 and stream_position <= 158:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)


	elif stream_position >= 182 and stream_position <= 185:
		if not material.get('blend_mode') == 2:
			material.set('blend_mode',2)


	elif stream_position >= 203.1 and stream_position <= 206:
		if not material.get('blend_mode') == 3:
			material.set('blend_mode',3)

	elif stream_position >= 209 and stream_position <= 212:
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
