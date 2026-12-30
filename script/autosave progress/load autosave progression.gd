extends Area2D

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
		print(GlobalVariables.last_checkpoint)
		
		
		
		#if GlobalVariables.last_checkpoint:
		var saved_game : SavedGame
		if ResourceLoader.exists(GlobalVariables.saved_game_path):
				saved_game = ResourceLoader.load(GlobalVariables.saved_game_path)
		else:
			saved_game = SavedGame.new()
			ResourceSaver.save(saved_game,GlobalVariables.saved_game_path)
		
		#GlobalVariables.last_checkpoint = saved_game.last_checkpoint
		
		#AmigaTransition.change_scene_to(GlobalVariables.last_checkpoint)
		AmigaTransition.change_scene_to(saved_game.last_checkpoint)
	pass
