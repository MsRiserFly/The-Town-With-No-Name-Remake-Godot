@tool
extends EditorScript

## Parent folder containing all the sprite folders.
const INPUT_FOLDER_PATH := "res://assets/animated cutscene/evil/wild card mcvee/card moves packed folder/player dealt packed folder/"

## Where the generated SpriteFrames resources will be saved.
const OUTPUT_FOLDER_PATH := "res://resource/spriteframes/enemies/wildcard mcvee/card moves packed folder/player dealt packed resources/"

const ANIMATION_FPS := 12.0

const IMAGE_EXTENSIONS := [
	"png",
	"jpg",
	"jpeg",
	"webp",
	"bmp",
	"svg",
	"tga"
]


func _run() -> void:

	# Open the input folder.
	var input_directory := DirAccess.open(INPUT_FOLDER_PATH)

	if input_directory == null:
		push_error("Could not open input folder: " + INPUT_FOLDER_PATH)
		return


	# Create the output folder if it doesn't exist.
	var output_absolute_path := ProjectSettings.globalize_path(OUTPUT_FOLDER_PATH)

	if not DirAccess.dir_exists_absolute(output_absolute_path):
		var error := DirAccess.make_dir_recursive_absolute(output_absolute_path)

		if error != OK:
			push_error("Could not create output folder.")
			return


	# Get every folder inside the input folder.
	var folders := input_directory.get_directories()


	# Process each folder separately.
	for folder_name in folders:

		_create_sprite_frames(folder_name)


	print("SpriteFrames generation completed!")


func _create_sprite_frames(folder_name: String) -> void:

	# Open the current folder.
	var folder_path := INPUT_FOLDER_PATH.path_join(folder_name)
	var current_directory := DirAccess.open(folder_path)

	if current_directory == null:
		push_error("Could not open folder: " + folder_path)
		return


	# Create a new SpriteFrames resource.
	var sprite_frames := SpriteFrames.new()

	## Remove the automatically created default animation.
	#sprite_frames.remove_animation("default")
#
	## Create an animation using the folder's name.
	#sprite_frames.add_animation(folder_name)

	# Configure the animation.
	sprite_frames.set_animation_speed(sprite_frames.get_animation_names()[0], ANIMATION_FPS)
	sprite_frames.set_animation_loop(sprite_frames.get_animation_names()[0], false)


	# Get every file inside the current folder.
	var pictures: Array[String] = []
	pictures.assign(current_directory.get_files())

	# Sort pictures like Godot's FileSystem.
	pictures.sort_custom(func(a: String, b: String) -> bool:
		return a.filenocasecmp_to(b) < 0
	)

	var added_frames := 0

	# Process every picture.
	for picture_name in pictures:

		# Check whether this file is an image.
		var extension := picture_name.get_extension().to_lower()

		if not IMAGE_EXTENSIONS.has(extension):
			continue


		# Build the full image path.
		var picture_path := folder_path.path_join(picture_name)


		# Load the image as a Texture2D.
		var picture_texture := ResourceLoader.load(picture_path) as Texture2D

		if picture_texture == null:
			push_warning("Could not load image: " + picture_path)
			continue


		# Add the picture to the animation.
		sprite_frames.add_frame(sprite_frames.get_animation_names()[0], picture_texture)

		added_frames += 1


	# Don't save an empty SpriteFrames resource.
	if added_frames == 0:
		push_warning("No valid images found in folder: " + folder_name)
		return


	# Build the output resource path.
	var output_path := OUTPUT_FOLDER_PATH.path_join(folder_name + ".tres")


	# Save the SpriteFrames resource.
	var save_error := ResourceSaver.save(sprite_frames, output_path)

	if save_error != OK:
		push_error("Failed to save SpriteFrames: " + output_path)
	else:
		print("Created: ", output_path, " | Frames: ", added_frames)

#chatgpt code
