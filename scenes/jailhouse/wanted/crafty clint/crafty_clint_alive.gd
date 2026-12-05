extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	if GlobalVariables.Current_kill_progression <= GlobalVariables.Kill_progression.Crafty_Clint:
		next_scene_path = 'res://scenes/jailhouse/wanted/wildcard mcvee/wildcard mcvee alive.tscn'
	else:
		next_scene_path = 'res://scenes/jailhouse/wanted/wildcard mcvee/wildcard mcvee dead.tscn'
