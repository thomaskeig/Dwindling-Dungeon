extends State
class_name EnemyIdle

@export var enemy: CharacterBody2D
@export var move_speed := 100.0
@export var patrol_radius := 250.0
@onready var sfx_heartbeat: AudioStreamPlayer = $"../../sfx_heartbeat"

var move_direction : Vector2
var wander_time : float

func randomize_wander():
	move_direction = Vector2.DOWN.rotated(randf_range(0, TAU))
	wander_time = randf_range(1, 3)

func Enter():
	print("Enemy entering IDLE state.")
	randomize_wander()
	sfx_heartbeat.stop()

func Update(delta: float):
	wander_time -= delta
	if wander_time < 0:
		randomize_wander()

func Physics_Update(_delta: float):
	if !enemy: return
	var distance_from_center = enemy.global_position.distance_to(enemy.patrol_center)
	if distance_from_center > patrol_radius:
		move_direction = (enemy.patrol_center - enemy.global_position).normalized()
	enemy.velocity = move_direction * move_speed
