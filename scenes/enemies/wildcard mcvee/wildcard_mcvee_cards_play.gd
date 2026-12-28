extends AnimatedCutsceneSprite2D_single
class_name AnimatedCutsceneSprite2D_chase_the_ace_minigame

@export var collision1 : Area2D
@export var collision2 : Area2D

func _ready() -> void:
	if not frame_changed.is_connected(_on_frame_changed):
		frame_changed.connect(_on_frame_changed)

	if get_children().size() == 2:
		if collision1 == null:
			collision1 = get_child(0)
		if collision2 == null:
			collision2 = get_child(1)

func _on_frame_changed():
	if frame == sprite_frames.get_frame_count(sprite_frames.get_animation_names()[0]) - 4:
		collision1.show()
		collision2.show()
