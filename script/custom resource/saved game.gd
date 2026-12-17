extends Resource
class_name SavedGame

const SAVE_PATH := "user://saved_game.tres"

@export var NotShane_hygine : int
#0 = smelly, 1 = clean

@export var immortal_issac_damaged : bool

@export var current_kill_progression : int

@export var last_checkpoint : String

#instance method to write to user://
func save() -> void:
	var error := ResourceSaver.save(self, SAVE_PATH)
	if error != OK:
		push_error("Failed to save game: ", + error)

#static method to load existing data or return a fresh file
static func load_or_create() -> SavedGame:
	if ResourceLoader.exists(SAVE_PATH):
		var loaded_data := ResourceLoader.load(SAVE_PATH) as SavedGame
		if loaded_data:
			return loaded_data
			
	return SavedGame.new()





#i handwrittened the gemini ai code
