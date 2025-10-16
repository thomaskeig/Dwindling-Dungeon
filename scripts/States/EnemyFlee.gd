# EnemyFlee.gd (Corrected and Final Version)
extends State
class_name EnemyFlee

@export var enemy: CharacterBody2D
@export var move_speed := 15000.0 # Use a large value

func Enter():
	print("Enemy entering FLEE state.")

func Physics_Update(_delta: float):
	if !enemy.player_ref:
		Transitioned.emit(self, "EnemyIdle")
		return

	var direction = (enemy.global_position - enemy.player_ref.global_position).normalized()
	
	enemy.velocity = direction * move_speed * _delta

func Exit():
	if enemy: 
		enemy.velocity = Vector2.ZERO
