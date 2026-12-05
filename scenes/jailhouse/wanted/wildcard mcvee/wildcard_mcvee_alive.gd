extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	if GlobalVariables.Current_kill_progression <= GlobalVariables.Kill_progression.Wildcard_McVEE:
		next_scene_path = 'res://scenes/jailhouse/wanted/massive jake/massive jake alive.tscn'
	else:
		next_scene_path = 'res://scenes/jailhouse/wanted/massive jake/massive jake dead.tscn'
