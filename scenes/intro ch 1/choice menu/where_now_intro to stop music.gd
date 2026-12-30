extends TextureRect

func _ready() -> void:
	stop_all_audio_players()
	
func stop_all_audio_players(node: Node = get_tree().root) -> void:
	if node is AudioStreamPlayer or node is AudioStreamPlayer2D or node is AudioStreamPlayer3D:
		node.stop()
	for child in node.get_children():
		stop_all_audio_players(child)
#i give up never mind
#wait no this is actually still helpful i jsut don't need to make it global
