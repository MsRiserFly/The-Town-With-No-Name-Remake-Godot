extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	GlobalVariables.Current_kill_progression = 1

func _exit_tree() -> void:
	var save_setting : SavedGame
	if ResourceLoader.exists(GlobalVariables.saved_game_path):
		save_setting = ResourceLoader.load(GlobalVariables.saved_game_path)
	else:
		save_setting = SavedGame.new()
		
	print("current kill progression saved as ",GlobalVariables.Current_kill_progression)
	save_setting.current_kill_progression = GlobalVariables.Current_kill_progression
	ResourceSaver.save(save_setting,GlobalVariables.saved_game_path)
	pass
