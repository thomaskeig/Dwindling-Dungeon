extends Node

# This variable will hold the player's keys.
var current_keys: int = 0

func add_key(amount: int):
	# We only add positive amounts.
	if amount > 0:
		current_keys += amount
		print("Added ", amount, " keys. Total: ", current_keys)

func remove_key(amount: int):
	if amount > 0:
		current_keys -= amount
		# This ensures keys never drop below zero.
		current_keys = max(0, current_keys)
		print("Removed ", amount, " keys. Total: ", current_keys)

func key_amount():
	return current_keys
	
func can_afford(cost: int) -> bool:
	return current_keys >= cost
