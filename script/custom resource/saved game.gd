extends Resource
## a custom resource to save game progression
class_name SavedGame

const SAVE_PATH := "user://saved_game.tres"

## 0 = smelly, 1 = clean, about notshane hygine
@export var NotShane_hygine : int

##if you already shot the imortal issac at the upstairs of saloon then == true
@export var immortal_issac_damaged : bool

## detemines the progression in which whom you killed
@export var current_kill_progression : int

## determines where was the last scene progression saved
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
# it sounds relativly easy but if else return are a bit tricky for me
