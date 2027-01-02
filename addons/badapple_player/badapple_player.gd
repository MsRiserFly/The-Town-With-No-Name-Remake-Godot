@tool
extends EditorPlugin

const AUTOLOAD_NAME = "BadApplePlayer"
const SCENE_PATH = "res://addons/badapple_player/BadApple_Stream_Player.tscn"

const AUTOLOAD_NAME_2 = "BadAppleSetting_Global"
const SCENE_PATH_2 = 'res://addons/badapple_player/bad apple overlay global.tscn'

#const SETTINGS_PREFIX = "BadApple_Player/bad_apple_player_preference/"

func _enable_plugin() -> void:
	pass
func _disable_plugin() -> void:
	pass
func _enter_tree() -> void:
	add_autoload_singleton(AUTOLOAD_NAME, SCENE_PATH)
	add_autoload_singleton(AUTOLOAD_NAME_2,SCENE_PATH_2)
	#_register_settings("bad apple video location","",TYPE_STRING,PROPERTY_HINT_FILE,"*.ogv")
	#_register_settings("transparency mode", 0, TYPE_INT, PROPERTY_HINT_ENUM,"Inside Empty,Outside Empty,White Part Transparent,Black Part Transparent")
	#_register_settings("start from", 0.0, TYPE_FLOAT,PROPERTY_HINT_RANGE,"0,250,0.001")
#
	#_register_settings("loop", false, TYPE_BOOL)
	#
	#_register_settings(
	#	"volume_db",
	#	0.0,
	#	TYPE_FLOAT,
	#	PROPERTY_HINT_RANGE,
	#	"-80,0,0.1"
	#)

	#print("Make sure to enable advanced settings in Project -> Project settings, or just search for bad apple in filter section of Project setting\n if you have issue disable and enable the plugin again \n -Bad Apple Plugin")

func _exit_tree() -> void:
	remove_autoload_singleton(AUTOLOAD_NAME)
	remove_autoload_singleton(AUTOLOAD_NAME_2)
	#_remove_setting("bad apple video location")
	#_remove_setting("transparency mode")
	#_remove_setting("loop")
	#_remove_setting("volume_db")
	#_remove_setting("start from")

#func _register_settings(setting_name : String, default_value : Variant, value_type: Variant.Type = 1,hint : PropertyHint = PROPERTY_HINT_NONE, hint_string:String = "") -> void:
#	var full_name = SETTINGS_PREFIX + setting_name
#	
#	if not ProjectSettings.has_setting(full_name):
#		ProjectSettings.set_setting(full_name, default_value)
#	ProjectSettings.set_initial_value(full_name, default_value)
#	
#	var property_info = {
#		"name": full_name,
#		"type": value_type
#	}
#	
#	if hint != PROPERTY_HINT_NONE:
#		property_info["hint"] = hint
#		
#	if not hint_string.is_empty():
#		property_info["hint_string"] = hint_string
#		
#	ProjectSettings.add_property_info(property_info)
#
#func _remove_setting(setting_name : String) -> void:
#	var full_name = SETTINGS_PREFIX + setting_name
#	if ProjectSettings.has_setting(full_name):
#		ProjectSettings.clear(full_name)
#
#	pass
