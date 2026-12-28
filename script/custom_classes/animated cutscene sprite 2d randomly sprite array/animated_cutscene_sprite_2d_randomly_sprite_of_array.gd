extends AnimatedCutsceneSprite2D_base
class_name AnimatedCutsceneSprite2D_randomly_single_sprite_array
#useless class since game doesnt obey the logic of randomized everything is scripted

@export var sprite_array_collection : SpriteArray_Resource
var randomed_sprite : SpriteFrames

func _ready() -> void:
	super()
	#if not frame_changed.is_connected(_on_frame_changed):
	#	frame_changed.connect(_on_frame_changed)
	randomed_sprite = sprite_array_collection.sprite_array.pick_random()
	sprite_frames = randomed_sprite
	GlobalVariables
	play()

#func _on_frame_changed():
#	if frame == sprite_frames.get_frame_count(sprite_frames.get_animation_names()[0]) - 2:
#		pass
	pass
