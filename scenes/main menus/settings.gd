extends Area2D

@export_file_path('*.tscn') var setting_scene = 'res://scenes/main menus/settings canvas_layer.tscn'

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
		do_something()

func do_something():
	var packedscene := ResourceLoader.load(setting_scene) as PackedScene
	var instantiated_packed_scene = packedscene.instantiate()
	call_deferred('add_child',instantiated_packed_scene)
