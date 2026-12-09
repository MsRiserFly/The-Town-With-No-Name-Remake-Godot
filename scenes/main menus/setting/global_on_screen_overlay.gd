extends CanvasLayer

signal main_menu_pressed

@export_file_path('*.tscn') var target_scene = 'res://scenes/main menus/main menu 1.tscn'

@export_file_path('*.tscn') var target_scene_2 = 'res://scenes/main menus/main menu 2 no credit.tscn'

func _ready() -> void:
	if not get_tree().node_added.is_connected(_on_node_added):
		get_tree().node_added.connect(_on_node_added)
	
	if scene_file_path == target_scene or scene_file_path == target_scene_2:
		hide()
	else:
		if visible == false:
			show()
	
func _on_setting_pressed() -> void:
	var packed_scene : PackedScene = ResourceLoader.load('res://scenes/main menus/settings canvas_layer.tscn')
	var packed_scene_instaniate = packed_scene.instantiate()
	
	call_deferred('add_child',packed_scene_instaniate)


func _on_main_menu_pressed() -> void:
	AmigaTransition.change_scene_to('res://scenes/main menus/main menu 1.tscn')
	main_menu_pressed.emit()

func _on_node_added(node : Node):
	#print(node)
	#print(node.scene_file_path)
	if node.scene_file_path:
		if node.scene_file_path == target_scene:
			hide()
		else:
			if visible == false:
				show()
		if node.scene_file_path == target_scene_2:
			hide()
		else:
			if visible == false:
				show()
