#extends AudioStreamPlayer
#
## check settings
## if amiga version ost this
##if dos version that
#var target_stop_scene: String = 'res://scenes/intro ch 1/choice menu/where_now_intro.tscn'
#
#func _ready() -> void:
#		
#	match SettingsAutoload.Version_Type:
#		0:
#			stream = load('res://assets/audio/music/chapter 0 intro/TTWNNTHEME og.ogg')
#		1:
#			stream = load('res://assets/audio/TOWN/TTWNPK.ogg')
#	
#	play()
#	
#	call_deferred('reparent',get_tree().root)
#	#get_tree().call_deferred('move_child',self,0)
#	#get_parent().move_child(self, 0)
#	
#
#	if not get_tree().node_added.is_connected(_on_node_added):
#		get_tree().node_added.connect(_on_node_added)
#
#	GlobalOnScreenOverlay.main_menu_pressed.connect(_on_main_menu_pressed_signal)
#
#func _on_node_added(node :Node):
#	if node.scene_file_path == target_stop_scene:
#		call_deferred('queue_free')
#
#func _on_main_menu_pressed_signal():
#	print("main menu pressed")
#	call_deferred('queue_free')
#
#
#
##didn't know _on_node_added exist suggested by gemini ai

#unused script decied to make it global
