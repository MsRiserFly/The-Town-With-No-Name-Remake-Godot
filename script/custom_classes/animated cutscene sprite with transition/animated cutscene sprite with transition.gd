extends AnimatedCutsceneSprite2D_sprite_array
class_name AnimatedCutsceneSprite2D_with_transition

func _on_sprite_array_finished():
	if next_scene_path:
		AmigaTransition.change_scene_to(next_scene_path)
	else:
		push_error("NO ASSIGNED NEXT SCENE PATH FOR THIS ANIAMTED CUTScene with transition")
