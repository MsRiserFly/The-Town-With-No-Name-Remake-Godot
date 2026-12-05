extends AudioStreamPlayer

# check settings
# if amiga version ost this
#if dos version that
var target_stop_scene: String = 'res://scenes/intro ch 1/choice menu/where_now_intro.tscn'

func _ready() -> void:
	if SettingsAutoload:
		SettingsAutoload.Version_Type = 1
		
	match SettingsAutoload.Version_Type:
		0:
			stream = load('res://assets/audio/music/chapter 0 intro/TTWNNTHEME og.ogg')
		1:
			stream = load('res://assets/audio/TOWN/TTWNPK.ogg')
	
	play()
	
	call_deferred('reparent',get_tree().root)
	

	if not get_tree().node_added.is_connected(_on_node_added):
		get_tree().node_added.connect(_on_node_added)

func _on_node_added(node :Node):
	if node.scene_file_path == target_stop_scene:
		queue_free()

#didn't know _on_node_added exist suggested by gemini ai
