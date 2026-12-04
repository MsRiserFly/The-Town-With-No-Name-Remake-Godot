extends AnimatedCutsceneSprite2D_sprite_array

func _ready() -> void:
	super()
	
	## this done for optimization and reducing lag stutter when loading credits
	ResourceLoader.load_threaded_request("res://scenes/intro ch 1/credit.tscn")
