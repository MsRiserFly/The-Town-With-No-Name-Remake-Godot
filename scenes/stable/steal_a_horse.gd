extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	match GlobalVariables.Current_kill_progression:
		GlobalVariables.Kill_progression.First_Kill:
			next_scene_path = 'uid://b4epy7060gdou'
			pass
		GlobalVariables.Kill_progression.Nasty_Ned:
			#next_scene_path = zippy zeke
			pass
		GlobalVariables.Kill_progression.Zippie_Zeke:
#			next_scene_path = crafty clint
			pass
		GlobalVariables.Kill_progression.Crafty_Clint:
			#next_scene_path = what now
			pass
