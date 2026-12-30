@tool
extends EditorPlugin

const AUTOLOAD_NAME = "BadApplePlayer"
const SCENE_PATH = "res://addons/badapple_player/BadApple_Stream_Player.tscn"

const SETTINGS_PREFIX = "BadApple_Player/bad_apple_player_preference/"

func _enable_plugin() -> void:
	pass
func _disable_plugin() -> void:
	pass
func _enter_tree() -> void:
	add_autoload_singleton(AUTOLOAD_NAME, SCENE_PATH)

func _exit_tree() -> void:
	remove_autoload_singleton(AUTOLOAD_NAME)
#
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
