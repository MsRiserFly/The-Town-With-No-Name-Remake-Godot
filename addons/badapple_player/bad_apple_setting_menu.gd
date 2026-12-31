extends CanvasLayer

@onready var play_stop_button: Button = %'play stop button'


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
	pass # Replace with function body.
