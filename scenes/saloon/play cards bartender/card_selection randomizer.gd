extends TextureRect

enum SELECTION {LEFT, MIDDLE, RIGHT}

@export var current_selected : SELECTION

func _ready() -> void:
	var random_number : int
	random_number = randi_range(SELECTION.values()[0],SELECTION.values()[-1])
	
	
	
	
	#print(SELECTION.values()[0])
	
