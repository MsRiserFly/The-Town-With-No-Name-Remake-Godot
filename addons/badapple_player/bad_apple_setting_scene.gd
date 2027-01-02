extends PanelContainer

var player: BadApple_Stream_Player

@export var bad_apple_setting_save_file : BadAppleSetting
const bad_apple_setting_save_location : String = "user://bad apple setting.tres"
# --------------------------------------------------
# NODE REFERENCES
# --------------------------------------------------
@onready var transparency_option: OptionButton = %'transparency OptionButton'

@onready var volume_label: Label = %'volume label'

@onready var volume_slider: HSlider = %'volume HSlider'

@onready var loop_button: CheckButton = %'loop CheckButton'

@onready var start_position_slider: HSlider = %'start position HSlider'

@onready var start_position_label: Label = %'start position Label'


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


func _on_quit_bad_apple_setting_pressed() -> void:
	set_setting_values_to_savefile()
	ResourceSaver.save(bad_apple_setting_save_file, bad_apple_setting_save_location)
	call_deferred('queue_free')
	

func _ready() -> void:
	loading_bad_apple_sved_setting()


func loading_bad_apple_sved_setting() -> void:
	if ResourceLoader.exists(bad_apple_setting_save_location):
		bad_apple_setting_save_file = ResourceLoader.load(bad_apple_setting_save_location)
	else:
		bad_apple_setting_save_file = BadAppleSetting.new()
	
func set_setting_values_to_savefile() -> void:
	bad_apple_setting_save_file.transparency_mode = transparency_option.selected
	
	bad_apple_setting_save_file.volume_db = volume_slider.value

func load_setting_save_file_to_internal_setting() -> void:
	transparency_option.selected = bad_apple_setting_save_file.transparency_mode
	
	volume_slider.value = bad_apple_setting_save_file.volume_db
