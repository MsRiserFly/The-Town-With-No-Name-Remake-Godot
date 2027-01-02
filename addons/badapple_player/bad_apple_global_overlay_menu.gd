extends CanvasLayer


const BAD_APPLE_SETTING_SCENE = 'res://addons/badapple_player/bad apple setting scene.tscn'
@onready var play_stop_button: Button = %'play stop button'
@onready var setting_button: Button = %'setting button'

func _on_play_stop_button_pressed() -> void:
	var badapple_player = BadApplePlayer.get_child(0) as VideoStreamPlayer
	if badapple_player.is_playing():
		badapple_player.stop()
		badapple_player.play()
		await get_tree().create_timer(0.5).timeout
		badapple_player.stop()
		play_stop_button.text = "Play bad apple"

	else:
		badapple_player.play()
		play_stop_button.text = "Stop bad apple"
		
func _on_setting_button_pressed() -> void:
	var packed_scene : Resource = ResourceLoader.load(BAD_APPLE_SETTING_SCENE)
	var packed_scene_instaniate : Node = packed_scene.instantiate()
	
	if setting_button.get_parent().get_child_count() <= 2:
		setting_button.get_parent().call_deferred('add_child',packed_scene_instaniate)
		#call_deferred('add_child',packed_scene_instaniate)
	pass
