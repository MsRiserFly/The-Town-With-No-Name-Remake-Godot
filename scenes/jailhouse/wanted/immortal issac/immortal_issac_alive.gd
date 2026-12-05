extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	if GlobalVariables.Current_kill_progression <= GlobalVariables.Kill_progression.Zippie_Zeke:
		next_scene_path = 'res://scenes/jailhouse/wanted/crafty clint/crafty clint alive.tscn'
	else:
		next_scene_path = 'res://scenes/jailhouse/wanted/crafty clint/crafty clint dead.tscn'
