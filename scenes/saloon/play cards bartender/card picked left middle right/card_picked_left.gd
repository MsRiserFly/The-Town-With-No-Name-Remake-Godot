extends AnimatedCutsceneSprite2D_sprite_array_gpt

@export_file("*.tscn") var next_selected_scene : String 

func _ready() -> void:
	super()
	if GlobalVariables.times_played_card_game >= 2:
		next_scene_path = next_selected_scene
	
