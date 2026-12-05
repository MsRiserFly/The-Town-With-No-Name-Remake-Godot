extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	if not GlobalVariables.immortal_issac_damaged:
		next_scene_path = 'res://scenes/jailhouse/wanted/immortal issac/immortal issac alive.tscn'
	else:

		next_scene_path = 'res://scenes/jailhouse/wanted/immortal issac/immortal issac dead.tscn'
