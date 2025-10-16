extends Control

class_name LanguageSelector
@onready var option_button: OptionButton = $OptionButton

@export var supported_languages: Array[FlagEntry] = []

func _ready() -> void:
	for i in range(supported_languages.size()):
		var lang = supported_languages[i]
		if lang and lang.language_code != "" and lang.icon:
			option_button.add_icon_item(lang.icon, "", i)
			



func _on_option_button_item_selected(index: int) -> void:
	var format_string = "Switch to %s"
	var actual_string = format_string % supported_languages[index].language
	print(actual_string)
