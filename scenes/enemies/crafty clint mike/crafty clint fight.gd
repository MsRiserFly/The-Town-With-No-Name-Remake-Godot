extends InteractiveChoiceArea2D

func _go_to_choiced_scene():
	GlobalVariables.Current_kill_progression = 3
	
	var saved_game : SavedGame
	if ResourceLoader.exists(GlobalVariables.saved_game_path):
		if saved_game is SavedGame:
			saved_game = ResourceLoader.load(GlobalVariables.saved_game_path)
		else:
			saved_game = SavedGame.new()
			ResourceSaver.save(saved_game,GlobalVariables.saved_game_path)
	else:
		saved_game = SavedGame.new()
		ResourceSaver.save(saved_game,GlobalVariables.saved_game_path)

	GlobalVariables.Current_kill_progression = 2
	ResourceSaver.save(saved_game,GlobalVariables.saved_game_path)
	if next_choiced_scene:
		get_tree().change_scene_to_file(next_choiced_scene)
