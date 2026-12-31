extends CanvasLayer

var player: BadApple_Stream_Player
# --------------------------------------------------
# NODE REFERENCES
# --------------------------------------------------

@onready var play_stop_button: Button = \
	$MarginContainer/HSplitContainer/PanelContainer/MarginContainer/VBoxContainer/Button

@onready var transparency_option: OptionButton = \
	$"MarginContainer/HSplitContainer/PanelContainer/MarginContainer/VBoxContainer/transparency mode/OptionButton"

@onready var volume_label: Label = \
	$"MarginContainer/HSplitContainer/PanelContainer/MarginContainer/VBoxContainer/volume hbox/volume"

@onready var volume_slider: HSlider = \
	$"MarginContainer/HSplitContainer/PanelContainer/MarginContainer/VBoxContainer/volume hbox/HSlider"

@onready var loop_button: CheckButton = \
	$"MarginContainer/HSplitContainer/PanelContainer/MarginContainer/VBoxContainer/loop/CheckButton"

@onready var start_position_slider: HSlider = \
	$"MarginContainer/HSplitContainer/PanelContainer/MarginContainer/VBoxContainer/start position/HSlider"

@onready var start_position_label: Label = \
	$"MarginContainer/HSplitContainer/PanelContainer/MarginContainer/VBoxContainer/start position/Label"

func _connect_controls() -> void:

	transparency_option.item_selected.connect(
		_on_transparency_selected
	)

	volume_slider.value_changed.connect(
		_on_volume_changed
	)

	loop_button.toggled.connect(
		_on_loop_toggled
	)

	start_position_slider.value_changed.connect(
		_on_start_position_changed
	)


# --------------------------------------------------
# TRANSPARENCY
# --------------------------------------------------

func _on_transparency_selected(index: int) -> void:
	#if updating_ui or player == null:
	#	return
	player.set_transparency_mode(index)


# --------------------------------------------------
# VOLUME
# --------------------------------------------------

func _on_volume_changed(value: float) -> void:

	#if updating_ui or player == null:
	#	return

	player.set_volume_db_setting(value)

	_update_volume_label(value)


func _update_volume_label(value: float) -> void:

	volume_label.text = "Volume: %.1f dB" % value


# --------------------------------------------------
# LOOP
# --------------------------------------------------

func _on_loop_toggled(enabled: bool) -> void:
	#if updating_ui or player == null:
	#	return

	player.set_loop_setting(enabled)


# --------------------------------------------------
# START POSITION
# --------------------------------------------------

func _on_start_position_changed(value: float) -> void:

	player.set_start_from_setting(value)

	_update_start_position_label(value)


func _update_start_position_label(value: float) -> void:

	start_position_label.text = "%.3f s" % value
