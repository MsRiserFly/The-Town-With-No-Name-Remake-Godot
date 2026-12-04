extends AnimatedCutsceneSprite2D_sprite_array

func _on_sprite_array_finished():
	match SettingsAutoload.Censor_Type:
		0:
			get_tree().change_scene_to_file("res://scenes/intro ch 1/notshane get out train/spider normal.tscn")
		1:
			get_tree().change_scene_to_file("res://scenes/intro ch 1/notshane get out train/spider no gore.tscn")
		2:
			get_tree().change_scene_to_file("res://scenes/intro ch 1/notshane get out train/spider no death.tscn")
