extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	if GlobalVariables.Current_kill_progression <= GlobalVariables.Kill_progression.Bad_bart:
		next_scene_path = 'res://scenes/jailhouse/wanted/evil eb alive.tscn'
	else:
		next_scene_path = 'res://scenes/jailhouse/wanted/evil eb alive.tscn'
