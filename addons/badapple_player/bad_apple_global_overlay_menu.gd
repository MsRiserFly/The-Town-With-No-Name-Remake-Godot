extends CanvasLayer


const BAD_APPLE_SETTING_SCENE = 'res://addons/badapple_player/bad apple setting scene.tscn'

@export var bad_apple_setting_save_file : BadAppleSetting
const bad_apple_setting_path : String = "user://bad apple setting.tres"

@onready var play_stop_button: Button = %'play stop button'
@onready var setting_button: Button = %'setting button'

func _on_play_stop_button_pressed() -> void:
	if ResourceLoader.exists(bad_apple_setting_path):
		bad_apple_setting_save_file = ResourceLoader.load(bad_apple_setting_path)
	else:
		bad_apple_setting_save_file = BadAppleSetting.new()
		ResourceSaver.save(bad_apple_setting_save_file,bad_apple_setting_path)
	
	var badapple_player = BadApplePlayer.get_child(0) as VideoStreamPlayer
	if badapple_player.is_playing():
		badapple_player.stop()
		badapple_player.play()
		await get_tree().create_timer(0.001).timeout
		badapple_player.stop()
		play_stop_button.text = "Play bad apple"
		
	else:
		update_setting_video()
		badapple_player.play()
		play_stop_button.text = "Stop bad apple"
		
func _on_setting_button_pressed() -> void:
	var packed_scene : Resource = ResourceLoader.load(BAD_APPLE_SETTING_SCENE)
	var packed_scene_instaniate : Node = packed_scene.instantiate()
	
	if setting_button.get_parent().get_child_count() <= 2:
		setting_button.get_parent().call_deferred('add_child',packed_scene_instaniate)
		#call_deferred('add_child',packed_scene_instaniate)
	pass

func update_setting_video() -> void:
	var badapple_player = BadApplePlayer.get_child(0) as BadApple_Stream_Player
	badapple_player.current_transparent_mode = bad_apple_setting_save_file.transparency_mode

	badapple_player.loop = bad_apple_setting_save_file.loop
	
	badapple_player.stream_position = bad_apple_setting_save_file.start_from
	
	badapple_player.volume_db = bad_apple_setting_save_file.volume_db
