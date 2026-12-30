extends AnimatedCutsceneSprite2D_sprite_array_gpt



func _ready() -> void:
	super()
	GlobalVariables.times_played_card_game += 1
	print(GlobalVariables.times_played_card_game)
	print(scene_file_path)
