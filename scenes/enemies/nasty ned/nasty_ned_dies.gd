extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	GlobalVariables.Current_kill_progression += 1

func _exit_tree() -> void:
	#var savefile
	#ResourceSaver.save(GlobalVariables.Current_kill_progression,"user://save/slot0.sav")
	pass
