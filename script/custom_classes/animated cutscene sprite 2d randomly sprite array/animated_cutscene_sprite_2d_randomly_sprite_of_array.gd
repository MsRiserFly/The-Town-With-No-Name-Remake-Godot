extends AnimatedCutsceneSprite2D_base
class_name AnimatedCutsceneSprite2D_randomly_single_sprite_array

@export var sprite_array_collection : SpriteArray_Resource
var randomed_sprite : SpriteFrames

func _ready() -> void:
	super()
	randomed_sprite = sprite_array_collection.sprite_array.pick_random()
	sprite_frames = randomed_sprite
	play()
