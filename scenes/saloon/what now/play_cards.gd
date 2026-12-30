extends InteractiveChoiceArea2D

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
		GlobalVariables.times_played_card_game = 0
		if GlobalVariables.Current_kill_progression == 3:
			next_choiced_scene = 'res://scenes/enemies/wildcard mcvee/wildcard mcvee enterance.tscn'
		_go_to_choiced_scene()
		
		
