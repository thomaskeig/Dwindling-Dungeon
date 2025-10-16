extends State
class_name EnemyStalk

@export var enemy: CharacterBody2D
@onready var sfx_heartbeat: AudioStreamPlayer = $"../../sfx_heartbeat"

func Enter():
	print("Enemy entering STALK state.")
	enemy.velocity = Vector2.ZERO
	sfx_heartbeat.play()
	

func Physics_Update(_delta: float):
	if !enemy or !enemy.player_ref:
		return
	
	# makes enemy look at player while stalking
	# enemy.look_at(enemy.player_ref.global_position)
