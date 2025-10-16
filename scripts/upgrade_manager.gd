extends Node

# This variable will hold the player's coins.
var upgrades = {
	"light_strength":
		{
			1: {
				"value": 5,
				"cost": 0
			},
			2: {
				"value": 7.5,
				"cost": 5
			},
			3: {
				"value": 10,
				"cost": 5
			},
			4: {
				"value": 12.5,
				"cost": 5
			},
			5: {
				"value": 15,
				"cost": 10
			},
			6: {
				"value": 17.5,
				"cost": 10
			},
			7: {
				"value": 20,
				"cost": 15
			},
			8: {
				"value": 22.5,
				"cost": 15
			},
			9: {
				"value": 25,
				"cost": 25
			},
			10: {
				"value": 27.5,
				"cost": 25
			},
			11: {
				"value": 30,
				"cost": 30
			},
			12: {
				"value": 32.5,
				"cost": 30
			},
			13: {
				"value": 35,
				"cost": 45
			},
			14: {
				"value": 37.5,
				"cost": 45
			},
			15: {
				"value": 40,
				"cost": 45
			},
			16: {
				"value": 42.5,
				"cost": 60
			},
			17: {
				"value": 45,
				"cost": 60
			},
			18: {
				"value": 47.5,
				"cost": 60
			},
			19: {
				"value": 50,
				"cost": 80
			},
			20: {
				"value": 52.5,
				"cost": 80
			},
		},
	"player_speed":
		{
			1: {
				"value": 10000,
				"cost": 0
			},
			2: {
				"value": 11000,
				"cost": 10
			},
			3: {
				"value": 12000,
				"cost": 10
			},
			4: {
				"value": 13000,
				"cost": 10
			},
			5: {
				"value": 14000,
				"cost": 15
			},
			6: {
				"value": 15000,
				"cost": 20
			},
			7: {
				"value": 16000,
				"cost": 20
			},
			8: {
				"value": 17000,
				"cost": 30
			},
			9: {
				"value": 18000,
				"cost": 30
			},
			10: {
				"value": 19000,
				"cost": 45
			},
			11: {
				"value": 20000,
				"cost": 45
			},
			12: {
				"value": 21000,
				"cost": 60
			},
			13: {
				"value": 22000,
				"cost": 65
			},
			14: {
				"value": 23000,
				"cost": 70
			},
			15: {
				"value": 24000,
				"cost": 75
			},
			16: {
				"value": 25000,
				"cost": 80
			},
			17: {
				"value": 26000,
				"cost": 85
			},
			18: {
				"value": 27000,
				"cost": 90
			},
			19: {
				"value": 28000,
				"cost": 95
			},
			20: {
				"value": 29000,
				"cost": 100
			},
		},
	"hearts":
		{
			1: {
				"value": 1,
				"cost": 0
			},
			2: {
				"value": 2,
				"cost": 75
			},
			3: {
				"value": 3,
				"cost": 150
			},
			4: {
				"value": 4,
				"cost": 200
			},
			5: {
				"value": 5,
				"cost": 250
			},
		},
	"coin_multiplier":
		{
			1: {
				"value": 1,
				"cost": 0
			},
			2: {
				"value": 2,
				"cost": 150
			},
			3: {
				"value": 3,
				"cost": 400
			}
		}
	}

var player_upgrades = {
	"light_strength": 1,
	"player_speed": 1,
	"hearts": 1,
	"coin_multiplier": 1
}

func get_stat_level(statistic):
	if upgrades.has(statistic):
		return player_upgrades[statistic]
	else:
		print("Statistic " + statistic + " not found.")
		return false

func get_stat_value(statistic):
	if upgrades.has(statistic):
		var stat_level = player_upgrades[statistic]
		return upgrades[statistic][stat_level]["value"]
	else:
		print("Statistic " + statistic + " not found.")
		return false

func get_stat_upgradecost(statistic):
	if upgrades.has(statistic):
		
		# Get the current level of the stat
		var current_stat_level = player_upgrades[statistic]
		
		# Check if stat is maxed out
		if current_stat_level >= get_stat_maxlevel(statistic):
			return null
		
		return upgrades[statistic][current_stat_level+1]["cost"]
		
	else:
		print("Statistic " + statistic + " not found.")
		return false
		
func get_stat_maxlevel(statistic):
	if upgrades.has(statistic):
		var stat_levels = upgrades[statistic]
		var levels_array = stat_levels.keys()
		
		var max_value = levels_array[0]
		
		for i in range(1, levels_array.size()):
			if levels_array[i] > max_value:
				max_value = levels_array[i]
		
		return max_value
	else:
		print("Statistic " + statistic + " not found.")
		return false
		
func upgrade_stat(statistic):
	if upgrades.has(statistic):
		var current_stat = player_upgrades[statistic]
		var stat_levels = upgrades[statistic]
		var levels_array = stat_levels.keys()
		
		var max_value = levels_array[0]
		
		for i in range(1, levels_array.size()):
			if levels_array[i] > max_value:
				max_value = levels_array[i]

		if max_value == current_stat:
			print("Statistic already at max level")
			return false
		
		player_upgrades[statistic] += 1
		print(statistic + " upgraded to level " + str(player_upgrades[statistic]))
		return true
		
	else:
		print("Statistic " + statistic + " not found.")
		return false
		

	
	
