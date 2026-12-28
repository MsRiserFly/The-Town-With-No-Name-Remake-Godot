
extends InteractiveChoiceArea2D
class_name InteractiveChoiceArea2D_dialogue_progression

@export_group("Kill Progression Scene Paths")

@export_file("*.tscn") var first_kill_scene: String = ""
@export_file("*.tscn") var nasty_ned_scene: String = ""
@export_file("*.tscn") var zippie_zeke_scene: String = ""
@export_file("*.tscn") var crafty_clint_scene: String = ""
@export_file("*.tscn") var wildcard_mcvee_scene: String = ""
@export_file("*.tscn") var massive_jake_scene: String = ""
@export_file("*.tscn") var bad_bart_scene: String = ""


func _ready() -> void:

	match GlobalVariables.Current_kill_progression:

		GlobalVariables.Kill_progression.First_Kill:
			next_choiced_scene = first_kill_scene

		GlobalVariables.Kill_progression.Nasty_Ned:
			next_choiced_scene = nasty_ned_scene

		GlobalVariables.Kill_progression.Zippie_Zeke:
			next_choiced_scene = zippie_zeke_scene

		GlobalVariables.Kill_progression.Crafty_Clint:
			next_choiced_scene = crafty_clint_scene

		GlobalVariables.Kill_progression.Wildcard_McVEE:
			next_choiced_scene = wildcard_mcvee_scene

		GlobalVariables.Kill_progression.Massive_Jake:
			next_choiced_scene = massive_jake_scene

		GlobalVariables.Kill_progression.Bad_bart:
			next_choiced_scene = bad_bart_scene

		_:
			push_warning("No matching Kill Progression found!")

	if next_choiced_scene.is_empty():
		push_warning(
			"No scene assigned for current Kill Progression!"
		)
