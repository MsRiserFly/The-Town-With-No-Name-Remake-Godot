extends AnimatedCutsceneSprite2D_sprite_array_gpt

func _ready() -> void:
	super()
	GlobalVariables.Current_kill_progression = 4

func _exit_tree() -> void:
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
	print("current kill progression saved as ",GlobalVariables.Current_kill_progression)
	saved_game.current_kill_progression = GlobalVariables.Current_kill_progression
	ResourceSaver.save(saved_game,GlobalVariables.saved_game_path)
	pass
