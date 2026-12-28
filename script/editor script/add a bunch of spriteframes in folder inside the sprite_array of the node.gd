@tool
extends Node
class_name spriteframes_in_folder_to_animated_cutscene_sprite_array
@export_tool_button("folder to sprite array confirm button") var folder_to_node_sprite_array_callable = _on_folder_to_array_pressed
@export_dir var input_resources_folder = "res://resource/spriteframes/enemies/wildcard mcvee/card moves packed folder/player dealt packed resources/"
@export var assigned_node_var : AnimatedCutsceneSprite2D_base
#technicly AnimatedCutsceneSprite2D_base doesnt have this but since there are 2 nodes that inhert it and both have sprite_array_collection then i used this classname but if someone miss used it it can lead to error

func _on_folder_to_array_pressed() -> void:
	_put_selected_folder_resources_inside_assined_node(input_resources_folder,assigned_node_var)

func _put_selected_folder_resources_inside_assined_node(folder:String,assigned_node: AnimatedCutsceneSprite2D_base):
	# Check assigned node.
	if assigned_node == null:
		push_error("No assigned node!")
		return


	# Open selected folder.
	var directory := DirAccess.open(folder)

	if directory == null:
		push_error("Could not open folder: " + folder)
		return


	var files: Array[String] = []

	files.assign(directory.get_files())

	files.sort_custom(func(a: String, b: String) -> bool:
		return a.filenocasecmp_to(b) < 0
	)


	# Create an array to store loaded SpriteFrames.
	var loaded_resources: Array[SpriteFrames] = []


	# Load every SpriteFrames resource.
	for file_name in files:

		var extension := file_name.get_extension().to_lower()

		if extension != "tres" and extension != "res":
			continue


		var resource_path := folder.path_join(file_name)

		var loaded_resource := ResourceLoader.load(resource_path) as SpriteFrames

		if loaded_resource == null:
			push_warning("Could not load SpriteFrames: " + resource_path)
			continue


		loaded_resources.append(loaded_resource)

	
	#if no sprite_array_collection_then_make a new one
	if assigned_node.sprite_array_collection == null:
		assigned_node.sprite_array_collection = SpriteArray_Resource.new()

	# Assign the loaded resources to the target node.
	assigned_node.sprite_array_collection.sprite_array = loaded_resources

	assigned_node.notify_property_list_changed()


	print("Loaded ", loaded_resources.size(), " SpriteFrames resources.")
