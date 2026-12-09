extends AudioStreamPlayer

@onready var h_slider: HSlider = $HSlider

func _ready() -> void:
	
	get_tree().create_timer(10).timeout.connect(fade_out_looped_music)

func fade_out_looped_music():
	var tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_CIRC)

		
	tween.tween_property(h_slider,'modulate:a',1,1)
	tween.tween_property(h_slider,'value',10,3)
	
