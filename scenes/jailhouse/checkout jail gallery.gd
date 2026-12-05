extends InteractiveChoiceArea2D

func _ready() -> void:
	if GlobalVariables.Current_kill_progression <= GlobalVariables.Kill_progression.First_Kill:
		next_choiced_scene = 'res://scenes/jailhouse/wanted/nasty ned/nasty ned alive.tscn'
	else:
				#GlobalVariables.Kill_progression.Nasty_Ned
		next_choiced_scene = 'res://scenes/jailhouse/wanted/nasty ned/nasty ned dead.tscn'
