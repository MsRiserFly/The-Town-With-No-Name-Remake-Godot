extends AnimatedCutsceneSprite2D_censored

func _ready() -> void:
	censored_no_death_sprite = load('res://resource/spriteframes/intro ch1/notshane step on spider/step on spider no death sprite.tres')

	censored_no_gore_sprite = load('res://resource/spriteframes/intro ch1/notshane step on spider/step on spider no gore sprite.tres')
	
	sprite_frames = load('res://resource/spriteframes/intro ch1/notshane step on spider/step on spider normal.tres')

	super()
