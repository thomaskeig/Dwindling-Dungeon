extends AudioStreamPlayer

@onready var sfx_eerie_ambiance = [
	preload("res://assets/audio/sound_effects/eerie-ambiance-sounds/eerie-sound1.mp3"),
	preload("res://assets/audio/sound_effects/eerie-ambiance-sounds/eerie-sound2.mp3"),
	preload("res://assets/audio/sound_effects/eerie-ambiance-sounds/eerie-sound3.mp3"),
	preload("res://assets/audio/sound_effects/eerie-ambiance-sounds/eerie-sound4.mp3"),
	preload("res://assets/audio/sound_effects/eerie-ambiance-sounds/eerie-sound5.mp3"),
	preload("res://assets/audio/sound_effects/eerie-ambiance-sounds/eerie-sound6.mp3"),
	preload("res://assets/audio/sound_effects/eerie-ambiance-sounds/eerie-sound7.mp3"),
	preload("res://assets/audio/sound_effects/eerie-ambiance-sounds/eerie-sound8.mp3")
]

func _ready() -> void:
	randomize()  # ensures different order each time you run the game
	connect("finished", Callable(self, "_on_finished"))
	_play_random_sound()  # start the first sound

func _play_random_sound() -> void:
	stream = sfx_eerie_ambiance[randi_range(0, sfx_eerie_ambiance.size() - 1)]
	play()

func _on_finished() -> void:
	_play_random_sound()
