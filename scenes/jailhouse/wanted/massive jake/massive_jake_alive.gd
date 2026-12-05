extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	if GlobalVariables.Current_kill_progression <= GlobalVariables.Kill_progression.Massive_Jake:
		next_scene_path = 'res://scenes/jailhouse/wanted/bad bart alive/bad bart alive.tscn'
	else:
		next_scene_path = 'res://scenes/jailhouse/wanted/bad bart alive/bad bart dead.tscn'
