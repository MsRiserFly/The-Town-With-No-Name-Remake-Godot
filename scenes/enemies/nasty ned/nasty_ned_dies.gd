extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	GlobalVariables.Current_kill_progression += 1
