extends Control

class_name MainMenu

func _ready() -> void:
	$Buttons/PlayButton.grab_focus()

func _on_play_button_pressed() -> void:
	print("Play button pressed")
	get_tree().change_scene_to_file("res://scenes/maps/main_map.tscn")


func _on_settings_pressed() -> void:
	print("Settings button pressed")
	get_tree().change_scene_to_file("res://scenes/ui/settings/Settings.tscn")


func _on_quit_button_pressed() -> void:
	print("Quit button pressed")
	get_tree().quit()


func _on_credits_button_pressed() -> void:
	print("Credits button pressed")
	get_tree().change_scene_to_file("res://scenes/ui/credits/credits.tscn")
