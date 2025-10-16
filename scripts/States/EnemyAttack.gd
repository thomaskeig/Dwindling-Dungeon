extends State
class_name EnemyAttack

@onready var sfx_hit: AudioStreamPlayer = $"../../sfx_hit"

@export var enemy: CharacterBody2D
@export var attack_speed := 400.0
@export var hit_range := 30.0

func Enter():
	print("Enemy entering ATTACK state.")
	sfx_hit.play()

func Physics_Update(_delta: float):
	if !enemy or !enemy.player_ref:
		Transitioned.emit(self, "EnemyIdle")
		return
	
	var distance_to_player = enemy.global_position.distance_to(enemy.player_ref.global_position)
	if distance_to_player <= hit_range:
		enemy.player_ref.take_damage(1)
		Transitioned.emit(self, "EnemyFlee")
		return
	
	var direction = (enemy.player_ref.global_position - enemy.global_position).normalized()
	enemy.velocity = direction * attack_speed

func Exit():
	if enemy and enemy.attack_timer and not enemy.attack_timer.is_stopped():
		enemy.attack_timer.start()
