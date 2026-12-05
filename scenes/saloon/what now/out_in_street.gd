extends InteractiveChoiceArea2D

func _ready() -> void:
	match GlobalVariables.Current_kill_progression:
		GlobalVariables.Kill_progression.First_Kill:
			next_choiced_scene = 'uid://b4epy7060gdou'
			pass
		GlobalVariables.Kill_progression.Nasty_Ned:
			#next_choiced_scene = zippy zeke
			pass
		GlobalVariables.Kill_progression.Zippie_Zeke:
#			nex scene crafty clint
			pass
		GlobalVariables.Kill_progression.Crafty_Clint:
			#what now
			pass
		_:
			next_choiced_scene = 'res://scenes/wherenow whatnow.tscn'
