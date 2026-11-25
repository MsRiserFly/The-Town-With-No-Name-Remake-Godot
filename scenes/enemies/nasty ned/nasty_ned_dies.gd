extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	VariableAutoload.Current_kill_progression += 1
