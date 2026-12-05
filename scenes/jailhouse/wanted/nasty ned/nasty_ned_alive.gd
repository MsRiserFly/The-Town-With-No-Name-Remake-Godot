extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	if GlobalVariables.Current_kill_progression <= GlobalVariables.Kill_progression.Nasty_Ned:
		next_scene_path = 'res://scenes/jailhouse/wanted/zippy zeke/zippy zeke alive.tscn'
	else:
		#GlobalVariables.Kill_progression.Zippie_Zeke
		next_scene_path = 'res://scenes/jailhouse/wanted/zippy zeke/zippy zeke dead.tscn'
