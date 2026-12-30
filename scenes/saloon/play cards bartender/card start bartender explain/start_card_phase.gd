extends AnimatedCutsceneSprite2D_sprite_array_gpt

@export_file("*.tscn") var card_shuffle_array : Array[String]

func _ready() -> void:
	super()
	next_scene_path = card_shuffle_array.pick_random()
	#print(ResourceUID.ensure_path(next_scene_path))
