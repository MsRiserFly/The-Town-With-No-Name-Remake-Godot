extends Resource
class_name BadAppleSetting


@export var selected_video_file: String = ""

@export_enum(
	"Inside Empty",
	"Outside Empty",
	"White Part Transparent",
	"Black Part Transparent"
)
var transparency_mode: int = 0

@export_range(0.0, 250.0, 0.001)
var start_from: float = 0.0

@export var loop: bool = false

@export_range(-80.0, 0.0, 0.1)
var volume_db: float = -6.0
