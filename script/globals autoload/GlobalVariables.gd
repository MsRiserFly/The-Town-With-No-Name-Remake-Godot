extends Node

enum NotShane_Hygine {Smelly,Clean}

@export var Current_notshane_hygine : NotShane_Hygine

## This is for save section
@export_file("*.tscn") var last_checkpoint

enum Kill_progression { ##enum used for progressing the story and enemies come for you
	First_Kill,##refers to evil eb's little brother
	Nasty_Ned,## Nasty Ned the guy who says "im gonna fall over so bye..."
	## the guy who runs & sounds like mig mig and is super fast
	Zippie_Zeke,
	## the guy who bombard you with bullets and stand still
	Crafty_Clint,
	## the infamous chase the ace card player
	Wildcard_McVEE,
	## the guy who says "that wasnt supposed to happen"
	Massive_Jake,
	## the guy who lit a ciggarete before he dies and has earring
	Bad_bart
}

@export var Current_kill_progression : Kill_progression
@export var immortal_issac_damaged : bool 
#if the game wasn't linear this wouldnt's solve the issue
#i guess i would have made a dictionary and and add the inital value of false or 0 for persons death
#but since the game is linear it's not my concern
@export var times_played_card_game : int


@export var saved_setting_path := "user://saved_setting.tres"
@export var saved_game_path := "user://saved_game.tres"
