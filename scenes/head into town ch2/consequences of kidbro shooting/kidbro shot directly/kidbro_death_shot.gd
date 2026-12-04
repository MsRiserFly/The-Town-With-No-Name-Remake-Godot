extends AnimatedCutsceneSprite2D_censored

func _ready() -> void:
	censored_no_death_sprite = load('res://resource/spriteframes/head into town after choice 1/kidbro deaths/kidbro death censored.tres')

	censored_no_gore_sprite = load('res://resource/spriteframes/head into town after choice 1/kidbro deaths/kidbro death censored.tres')
	
	sprite_frames = load('res://resource/spriteframes/head into town after choice 1/kidbro deaths/kidbro death normal.tres')

	super()
