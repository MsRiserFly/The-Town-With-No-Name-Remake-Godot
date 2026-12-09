extends InteractiveChoiceArea2D

func _ready() -> void:
	match GlobalVariables.Current_kill_progression:
		GlobalVariables.Kill_progression.First_Kill:
			next_choiced_scene = 'res://scenes/trainstation/oldtimer talk 2.tscn'
			pass
		GlobalVariables.Kill_progression.Nasty_Ned:
			next_choiced_scene = 'res://scenes/trainstation/oldtimer talk 3.tscn'
			pass
		GlobalVariables.Kill_progression.Zippie_Zeke:
			next_choiced_scene = 'res://scenes/trainstation/oldtimer talk 4.tscn'
			pass
		GlobalVariables.Kill_progression.Crafty_Clint:
			next_choiced_scene = 'res://scenes/trainstation/oldtimer talk 5.tscn'
			pass
		GlobalVariables.Kill_progression.Wildcard_McVEE:
			next_choiced_scene = 'res://scenes/trainstation/oldtimer talk 6.tscn'
		GlobalVariables.Kill_progression.Massive_Jake:
			next_choiced_scene = 'res://scenes/trainstation/oldtimer talk 7.tscn'
		GlobalVariables.Kill_progression.Bad_bart:
			next_choiced_scene = 'res://scenes/trainstation/oldtimer talk 8.tscn'
