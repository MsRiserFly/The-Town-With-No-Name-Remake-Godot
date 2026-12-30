extends AudioStreamPlayer_multi_version


func _ready() -> void:
	super()
	call_deferred('reparent',get_tree().root)
