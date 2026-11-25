extends AnimatedCutsceneSprite2D_sprite_array

@export_file("*.tscn") var fail_scene
@export_file("*.tscn") var success_scene

func _on_sprite_array_finished():
	match VariableAutoload.Current_notshane_hygine:
		VariableAutoload.NotShane_Hygine.Smelly:
			if fail_scene:
				get_tree().change_scene_to_file(fail_scene)
		VariableAutoload.NotShane_Hygine.Clean:
			if success_scene:
				get_tree().change_scene_to_file(success_scene)
	pass
