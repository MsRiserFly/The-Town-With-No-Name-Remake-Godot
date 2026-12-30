extends InteractiveChoiceArea2D

func _ready() -> void:
	match GlobalVariables.Current_kill_progression:
		GlobalVariables.Kill_progression.First_Kill:
			next_choiced_scene = 'res://scenes/enemies/nasty ned/first nasty ned.tscn'
			pass
		GlobalVariables.Kill_progression.Nasty_Ned:
			next_choiced_scene = 'res://scenes/enemies/zippy zeke/zippy zeke enterance.tscn'
			pass
		GlobalVariables.Kill_progression.Zippie_Zeke:
			next_choiced_scene = 'res://scenes/enemies/crafty clint mike/crafty clint enterance.tscn'
			pass
		GlobalVariables.Kill_progression.Crafty_Clint:
			next_choiced_scene = 'res://scenes/wherenow whatnow.tscn'
			pass
		
		GlobalVariables.Kill_progression.Wildcard_McVEE:
			next_choiced_scene = 'res://scenes/enemies/massive jake/massive jake enterance.tscn'
		GlobalVariables.Kill_progression.Massive_Jake:
			next_choiced_scene = 'res://scenes/enemies/bad bart/bad bart enterance.tscn'
		GlobalVariables.Kill_progression.Bad_bart:
			next_choiced_scene = 'res://scenes/enemies/evil eb/evil eb enterance.tscn'
