extends InteractiveChoiceArea2D

@export_file("*.tscn") var card_picked_up_array : Array[String]

func _ready() -> void:
	next_choiced_scene = card_picked_up_array.pick_random()
	pass
#don't n`know fyck`
