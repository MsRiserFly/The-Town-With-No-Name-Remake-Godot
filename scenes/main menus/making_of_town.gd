extends InteractiveChoiceArea2D

func _go_to_choiced_scene():
	$AudioStreamPlayer.play()
	await $AudioStreamPlayer.finished
	if next_choiced_scene:
		get_tree().change_scene_to_file(next_choiced_scene)
