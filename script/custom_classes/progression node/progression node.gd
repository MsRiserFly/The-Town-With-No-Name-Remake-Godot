extends Node

@export var Progression : GlobalVariables.Kill_progression

func _ready() -> void:
	print(Progression)
	SaveManager.data.current_kill_progression = Progression
	SaveManager.save_game()
	#the ai code doesn't work
	pass
