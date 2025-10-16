extends Control

class_name Settings

@onready var MASTER_BUS_ID = AudioServer.get_bus_index("Master")
@onready var MUSIC_BUS_ID = AudioServer.get_bus_index("Music")
@onready var SFX_BUS_ID = AudioServer.get_bus_index("SFX")

@onready var music_player: AudioStreamPlayer = $MusicPlayer
@onready var sfx_player: AudioStreamPlayer = $SFXPlayer

func _ready() -> void:
	$VBoxContainer/HBoxContainer/MasterSlider.grab_focus()
	
	$VBoxContainer/HBoxContainer/MasterSlider.set_value_no_signal(db_to_linear(AudioServer.get_bus_volume_db(MASTER_BUS_ID)))
	$VBoxContainer/HBoxContainer2/MusicSlider.set_value_no_signal(db_to_linear(AudioServer.get_bus_volume_db(MUSIC_BUS_ID)))
	$VBoxContainer/HBoxContainer3/SoundEffectsSlider.set_value_no_signal(db_to_linear(AudioServer.get_bus_volume_db(SFX_BUS_ID)))

func _on_master_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(MASTER_BUS_ID, linear_to_db(value))
	AudioServer.set_bus_mute(MASTER_BUS_ID, value < 0.05)


func _on_music_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(MUSIC_BUS_ID, linear_to_db(value))
	AudioServer.set_bus_mute(MUSIC_BUS_ID, value < 0.05)


func _on_sound_effects_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(SFX_BUS_ID, linear_to_db(value))
	AudioServer.set_bus_mute(SFX_BUS_ID, value < 0.05)


func _on_musictest_button_pressed() -> void:
	if music_player.playing:
		music_player.stop()
	else:
		music_player.play()
		


func _on_sfx_test_button_pressed() -> void:
	sfx_player.play()


func _on_exit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/menu/MainMenu.tscn")
