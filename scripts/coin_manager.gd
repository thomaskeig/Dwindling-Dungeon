extends Node

# This variable will hold the player's coins.
var current_coins: int = 0

func add_coins(amount: int):
	# We only add positive amounts.
	if amount > 0:
		current_coins += amount
		print("Added ", amount, " coins. Total: ", current_coins)

func remove_coins(amount: int):
	if amount > 0:
		current_coins -= amount
		# This ensures coins never drop below zero.
		current_coins = max(0, current_coins)
		print("Removed ", amount, " coins. Total: ", current_coins)

func coin_amount():
	return current_coins
	
func can_afford(cost: int) -> bool:
	return current_coins >= cost
