extends Resource
## resource specifily used for saving setting
class_name SaveSetting

@export var master_volume : float = 80
@export var sfx_volume : float = 80
@export var music_volume : float = 80
@export var voice_volume : float = 80

##censor type to swap some of the gore or violent scenes to something more family friendly, 0 = "Uncensored", 1 == "No Blood", 2 == "No Death"
@export var censor_type : int = 0 # [Censored Type]

## determines if music and sounds are based on dos version or amiga version since there are some differences
@export var music_sound_effect_version : int = 0
