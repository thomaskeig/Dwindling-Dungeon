extends Control

@onready var stats_label = $Stats
@onready var player_character: = $"../../PlayerCharacter"

func _process(delta):
	var coins = CoinManager.current_coins
	var hearts = player_character.current_hearts
	stats_label.text = 'Coins: '+str(coins)+'\nHearts: '+str(hearts)+'/'+str(UpgradeManager.get_stat_value("hearts"))+'\nKeys: '+str(KeyManager.key_amount())

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/ShopMenu.tscn")
