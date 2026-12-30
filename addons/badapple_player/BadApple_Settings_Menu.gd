extends CanvasLayer


var _player: Node

var _root: Control

var _play_button: Button
var _toggle_button: Button

var _panel: PanelContainer

var _video_option: OptionButton
var _transparency_option: OptionButton

var _start_slider: HSlider
var _start_value_label: Label

var _volume_slider: HSlider
var _volume_value_label: Label

var _loop_check: CheckButton

var _status_label: Label

var _video_files := PackedStringArray()

var _updating_ui := false


# --------------------------------------------------
# INITIALIZATION
# --------------------------------------------------

func setup(target_player: Node) -> void:

	_player = target_player

	layer = 10

	_build_ui()

	_refresh_ui()


func _process(_delta: float) -> void:

	_update_play_button()


# --------------------------------------------------
# BUILD UI
# --------------------------------------------------

func _build_ui() -> void:

	_root = Control.new()

	_root.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	_root.mouse_filter = Control.MOUSE_FILTER_IGNORE

	add_child(_root)


	# ------------------------------
	# PLAY / STOP BUTTON
	# ------------------------------

	_play_button = Button.new()

	_play_button.text = "Play Bad Apple"

	_play_button.anchor_left = 1.0
	_play_button.anchor_right = 1.0

	_play_button.offset_left = -190
	_play_button.offset_right = -16

	_play_button.offset_top = 16
	_play_button.offset_bottom = 52

	_play_button.pressed.connect(
		_on_play_stop_pressed
	)

	_root.add_child(_play_button)


	# ------------------------------
	# SETTINGS BUTTON
	# ------------------------------

	_toggle_button = Button.new()

	_toggle_button.text = "Bad Apple Settings"

	_toggle_button.anchor_left = 1.0
	_toggle_button.anchor_right = 1.0

	_toggle_button.offset_left = -190
	_toggle_button.offset_right = -16

	_toggle_button.offset_top = 60
	_toggle_button.offset_bottom = 96

	_toggle_button.pressed.connect(
		_toggle_panel
	)

	_root.add_child(_toggle_button)


	# ------------------------------
	# SETTINGS PANEL
	# ------------------------------

	_panel = PanelContainer.new()

	_panel.anchor_left = 1.0
	_panel.anchor_right = 1.0

	_panel.offset_left = -410
	_panel.offset_right = -16

	_panel.offset_top = 106
	_panel.offset_bottom = 560

	_panel.visible = false

	_root.add_child(_panel)


	var margin := MarginContainer.new()

	margin.add_theme_constant_override("margin_left", 12)
	margin.add_theme_constant_override("margin_right", 12)
	margin.add_theme_constant_override("margin_top", 12)
	margin.add_theme_constant_override("margin_bottom", 12)

	_panel.add_child(margin)


	var scroll := ScrollContainer.new()

	scroll.custom_minimum_size = Vector2(360, 420)

	margin.add_child(scroll)


	var content := VBoxContainer.new()

	content.add_theme_constant_override("separation", 10)

	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	scroll.add_child(content)


	# ------------------------------
	# TITLE
	# ------------------------------

	var title := Label.new()

	title.text = "Bad Apple Player Settings"

	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	content.add_child(title)


	content.add_child(HSeparator.new())


	# ------------------------------
	# VIDEO SELECTION
	# ------------------------------

	var video_label := Label.new()

	video_label.text = "Video Source"

	content.add_child(video_label)


	var video_row := HBoxContainer.new()

	content.add_child(video_row)


	_video_option = OptionButton.new()

	_video_option.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	_video_option.item_selected.connect(
		_on_video_selected
	)

	video_row.add_child(_video_option)


	var refresh_button := Button.new()

	refresh_button.text = "Refresh"

	refresh_button.pressed.connect(
		_on_refresh_pressed
	)

	video_row.add_child(refresh_button)


	# ------------------------------
	# TRANSPARENCY MODE
	# ------------------------------

	var transparency_label := Label.new()

	transparency_label.text = "Transparency Mode"

	content.add_child(transparency_label)


	_transparency_option = OptionButton.new()

	_transparency_option.add_item("Inside Empty")
	_transparency_option.add_item("Outside Empty")
	_transparency_option.add_item("White Part Transparent")
	_transparency_option.add_item("Black Part Transparent")

	_transparency_option.item_selected.connect(
		_on_transparency_selected
	)

	content.add_child(_transparency_option)


	content.add_child(HSeparator.new())


	# ------------------------------
	# START FROM
	# ------------------------------

	var start_row := HBoxContainer.new()

	content.add_child(start_row)


	var start_label := Label.new()

	start_label.text = "Start From"

	start_row.add_child(start_label)


	var start_spacer := Control.new()

	start_spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	start_row.add_child(start_spacer)


	_start_value_label = Label.new()

	start_row.add_child(_start_value_label)


	_start_slider = HSlider.new()

	_start_slider.min_value = 0.0
	_start_slider.max_value = 250.0
	_start_slider.step = 0.1

	_start_slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	_start_slider.value_changed.connect(
		_on_start_from_changed
	)

	content.add_child(_start_slider)


	var start_note := Label.new()

	start_note.text = "Applied when the video starts or is changed."

	content.add_child(start_note)


	content.add_child(HSeparator.new())


	# ------------------------------
	# LOOP
	# ------------------------------

	_loop_check = CheckButton.new()

	_loop_check.text = "Loop Video"

	_loop_check.toggled.connect(
		_on_loop_toggled
	)

	content.add_child(_loop_check)


	# ------------------------------
	# VOLUME
	# ------------------------------

	var volume_row := HBoxContainer.new()

	content.add_child(volume_row)


	var volume_label := Label.new()

	volume_label.text = "Volume"

	volume_row.add_child(volume_label)


	var volume_spacer := Control.new()

	volume_spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	volume_row.add_child(volume_spacer)


	_volume_value_label = Label.new()

	volume_row.add_child(_volume_value_label)


	_volume_slider = HSlider.new()

	_volume_slider.min_value = -80.0
	_volume_slider.max_value = 0.0
	_volume_slider.step = 0.1

	_volume_slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	_volume_slider.value_changed.connect(
		_on_volume_changed
	)

	content.add_child(_volume_slider)


	content.add_child(HSeparator.new())


	# ------------------------------
	# STATUS
	# ------------------------------

	_status_label = Label.new()

	_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

	content.add_child(_status_label)


# --------------------------------------------------
# PLAY / STOP
# --------------------------------------------------

func _on_play_stop_pressed() -> void:

	if _player == null:
		return

	if _player.call("is_video_playing"):

		_player.call("stop_video")

	else:

		_player.call("start_video")

	_update_play_button()


func _update_play_button() -> void:

	if _play_button == null or _player == null:
		return

	var has_video: bool = _player.call("has_video")

	var playing: bool = _player.call("is_video_playing")

	_play_button.disabled = not has_video

	if playing:

		_play_button.text = "Stop Bad Apple"

	else:

		_play_button.text = "Play Bad Apple"


# --------------------------------------------------
# REFRESH SETTINGS UI
# --------------------------------------------------

func _refresh_ui() -> void:

	if _player == null:
		return

	_updating_ui = true

	_refresh_video_dropdown()

	_transparency_option.select(
		_player.call("get_transparency_mode")
	)

	var start_value: float = _player.call(
		"get_start_from_setting"
	)

	_start_slider.value = start_value

	_start_value_label.text = "%.3f s" % start_value


	var volume_value: float = _player.call(
		"get_volume_db_setting"
	)

	_volume_slider.value = volume_value

	_volume_value_label.text = "%.1f dB" % volume_value


	_loop_check.button_pressed = _player.call(
		"get_loop_setting"
	)

	_updating_ui = false

	_update_play_button()


func _refresh_video_dropdown() -> void:

	_video_files = _player.call(
		"refresh_video_files"
	)

	_video_option.clear()


	if _video_files.is_empty():

		_video_option.add_item("No OGV files found")

		_video_option.disabled = true

		_status_label.text = (
			"Place your OGV files inside:\n"
			+ "user://bad_apple_video"
		)

		return


	_video_option.disabled = false


	for file_name in _video_files:

		_video_option.add_item(file_name)


	var selected_file: String = _player.call(
		"get_selected_video_file"
	)

	var selected_index := _video_files.find(selected_file)

	if selected_index == -1:
		selected_index = 0


	_video_option.select(selected_index)


	_status_label.text = (
		"Video directory:\n"
		+ "user://bad_apple_video"
	)


# --------------------------------------------------
# VIDEO SELECTION
# --------------------------------------------------

func _on_video_selected(index: int) -> void:

	if _updating_ui:
		return

	if index < 0 or index >= _video_files.size():
		return


	var loaded: bool = _player.call(
		"select_video_file",
		_video_files[index]
	)


	if loaded:

		_status_label.text = "Video loaded successfully."

	else:

		_status_label.text = "Could not load selected video."


	_update_play_button()


func _on_refresh_pressed() -> void:

	if _player == null:
		return

	_updating_ui = true

	_refresh_video_dropdown()

	_updating_ui = false

	_update_play_button()


# --------------------------------------------------
# TRANSPARENCY
# --------------------------------------------------

func _on_transparency_selected(index: int) -> void:

	if _updating_ui:
		return

	_player.call(
		"set_transparency_mode",
		index
	)


# --------------------------------------------------
# START FROM
# --------------------------------------------------

func _on_start_from_changed(value: float) -> void:

	if _updating_ui:
		return

	_start_value_label.text = "%.3f s" % value

	_player.call(
		"set_start_from_setting",
		value
	)


# --------------------------------------------------
# LOOP
# --------------------------------------------------

func _on_loop_toggled(button_pressed: bool) -> void:

	if _updating_ui:
		return

	_player.call(
		"set_loop_setting",
		button_pressed
	)


# --------------------------------------------------
# VOLUME
# --------------------------------------------------

func _on_volume_changed(value: float) -> void:

	if _updating_ui:
		return

	_volume_value_label.text = "%.1f dB" % value

	_player.call(
		"set_volume_db_setting",
		value
	)


# --------------------------------------------------
# MENU VISIBILITY
# --------------------------------------------------

func _toggle_panel() -> void:

	_panel.visible = not _panel.visible

	if _panel.visible:

		_toggle_button.text = "Close Settings"

	else:

		_toggle_button.text = "Bad Apple Settings"


# --------------------------------------------------
# KEYBOARD SHORTCUT
# --------------------------------------------------

func _unhandled_input(event: InputEvent) -> void:

	if event is InputEventKey:

		if event.pressed and not event.echo and event.keycode == KEY_F8:

			_toggle_panel()

			get_viewport().set_input_as_handled()
