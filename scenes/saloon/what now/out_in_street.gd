extends InteractiveChoiceArea2D

func _ready() -> void:
	match VariableAutoload.Current_kill_progression:
		VariableAutoload.Kill_progression.First_Kill:
			next_choiced_scene = 'uid://b4epy7060gdou'
			pass
		VariableAutoload.Kill_progression.Nasty_Ned:
			#next_choiced_scene = zippy zeke
			pass
		VariableAutoload.Kill_progression.Zippie_Zeke:
#			nex scene crafty clint
			pass
		VariableAutoload.Kill_progression.Crafty_Clint:
			#what now
			pass
