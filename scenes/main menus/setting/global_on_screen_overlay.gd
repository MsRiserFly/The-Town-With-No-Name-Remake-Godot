extends CanvasLayer

#signal main_menu_pressed

#@export_file_path('*.tscn') var target_scene = 'res://scenes/main menus/main menu 1.tscn'
#
#@export_file_path('*.tscn') var target_scene_2 = 'res://scenes/main menus/main menu 2 no credit.tscn'

func _ready() -> void:
	#if not get_tree().node_added.is_connected(_on_node_added):
	#	get_tree().node_added.connect(_on_node_added)
		pass
	#if scene_file_path == target_scene or scene_file_path == target_scene_2:
	#	hide()
	#else:
	#	if visible == false:
	#		show()
	
func _on_setting_pressed() -> void:
	var packed_scene : PackedScene = ResourceLoader.load('res://scenes/main menus/settings canvas_layer.tscn')
	var packed_scene_instaniate : Node = packed_scene.instantiate()
	
	if get_child_count() <= 1:
		print(get_child_count())
		call_deferred('add_child',packed_scene_instaniate)
	


func stop_all_audio_players(node: Node = get_tree().root) -> void:
	if node is AudioStreamPlayer or node is AudioStreamPlayer2D or node is AudioStreamPlayer3D:
		node.stop()
	for child in node.get_children():
		stop_all_audio_players(child)

func _on_main_menu_pressed() -> void:
	AmigaTransition.change_scene_to('res://scenes/main menus/main menu 1.tscn')
	stop_all_audio_players()
	#main_menu_pressed.emit()

#func _on_node_added(node : Node):
#	#print(node)
#	#print(node.scene_file_path)
#	if node.scene_file_path:
#		if node.scene_file_path == target_scene:
#			hide()
#		else:
#			if visible == false:
#				show()
#		if node.scene_file_path == target_scene_2:
#			hide()
#		else:
#			if visible == false:
#				show()


func _on_save_current_scene_pressed() -> void:
	print(get_tree().root.get_child(-1).scene_file_path)
	GlobalVariables.last_checkpoint = get_tree().root.get_child(-1).scene_file_path
	
	
	var saved_game : SavedGame
	if ResourceLoader.exists(GlobalVariables.saved_game_path):
		saved_game = ResourceLoader.load(GlobalVariables.saved_game_path)
	else:
		saved_game = SavedGame.new()
		ResourceSaver.save(saved_game,GlobalVariables.saved_game_path)
	
	saved_game.last_checkpoint = GlobalVariables.last_checkpoint
		
	ResourceSaver.save(saved_game,GlobalVariables.saved_game_path)
	pass
