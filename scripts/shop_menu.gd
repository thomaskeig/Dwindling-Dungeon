extends Control

@onready var timer = $Timer

@onready var coin_count = $ShopMenu/MarginContainer/VBoxContainer/Title
@onready var sfx_blow: AudioStreamPlayer = $sfx_blow
@onready var sfx_purchase: AudioStreamPlayer = $sfx_blow/sfx_purchase
@onready var sfx_no: AudioStreamPlayer = $sfx_blow/sfx_no

@onready var key_price = 150

func _ready():
	_update_text()
	sfx_blow.play()
	$ShopMenu/MarginContainer/VBoxContainer/StartButton.grab_focus()
	
func _update_text():
	coin_count.text = str(CoinManager.coin_amount()) + " Coins"
	
	var stat_scene_names = ['LightStrength', 'PlayerSpeed', 'Hearts', 'CoinMultiplier']
	var stat_backend_names = ['light_strength', 'player_speed', 'hearts', 'coin_multiplier']
	
	for i in range(stat_scene_names.size()):
		
		var current_level = get_node("ShopMenu/MarginContainer/VBoxContainer/" + stat_scene_names[i] + "/CurrentLevel")
		var button = get_node("ShopMenu/MarginContainer/VBoxContainer/" + stat_scene_names[i] + "/Button")
		
		current_level.text = str(UpgradeManager.get_stat_level(stat_backend_names[i])) + '/' + str(UpgradeManager.get_stat_maxlevel(stat_backend_names[i]))
		var upg_cost = UpgradeManager.get_stat_upgradecost(stat_backend_names[i])
		if upg_cost != null:
			button.text = str(upg_cost) + ' Coins'
		else:
			button.text = 'MAX LEVEL'
			button.disabled = true
	
	# Update Key Text
	var key_count = get_node("ShopMenu/MarginContainer/VBoxContainer/Keys/CurrentLevel")
	var key_button = get_node("ShopMenu/MarginContainer/VBoxContainer/Keys/Button")
	
	key_count.text = str(KeyManager.key_amount())
	key_button.text = str(key_price) + ' Coins'
	
func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/maps/main_map.tscn")

func _process_upgrade(statistic):
	# Check if player can afford
	var upgrade_cost = UpgradeManager.get_stat_upgradecost(statistic)
	
	# Check if is already at max level
	if upgrade_cost == null:
		print("Already max level")
		sfx_no.play()
		return
		
	if upgrade_cost > CoinManager.coin_amount():
		print("Can't afford!")
		sfx_no.play()
		return
	
	# Player can afford...
	CoinManager.remove_coins(upgrade_cost) # Take Coins
	UpgradeManager.upgrade_stat(statistic) # Give upgrade
	_update_text() # Update Text on screen
	sfx_purchase.play()
	
func _on_light_strength_upgrade() -> void:
	_process_upgrade("light_strength")

func _on_player_speed_upgrade() -> void:
	_process_upgrade("player_speed")

func _on_health_upgrade() -> void:
	_process_upgrade("hearts")
	
func _on_coin_multiplier_upgrade() -> void:
	_process_upgrade("coin_multiplier")

func _on_key_purchase() -> void:
	if not CoinManager.can_afford(key_price):
		print("Can't afford key.")
		sfx_no.play()
		return
	
	CoinManager.remove_coins(key_price) # Take Money
	KeyManager.add_key(1) # Give Key
	_update_text() # Update Text on-screen
	sfx_purchase.play()
