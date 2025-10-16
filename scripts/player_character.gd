@tool
extends CharacterBody2D
class_name PlayerCharacter

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var sfx_walk: AudioStreamPlayer = $sfx_walk
@onready var player_point_light = $PointLight2D
@onready var timer = $"../Timer"
@onready var light_area_shape = $LightArea/CollisionShape2D
@onready var invincibility_timer = $InvincibilityTimer
@onready var sfx_blow: AudioStreamPlayer = $sfx_blow
@onready var sfx_hit: AudioStreamPlayer = $sfx_hit

@export var max_collision_radius := 300.0

@export var min_light_scale := 0.8  # The scale of the light when the timer is empty
@export var max_light_scale := 20.0   # The scale of the light when the timer is full

var current_hearts: int
var is_invincible := false
var last_direction: String = "down"

func _ready():
	# This check prevents the code from running in the editor
	if Engine.is_editor_hint():
		return

	current_hearts = UpgradeManager.get_stat_value("hearts")
	invincibility_timer.wait_time = 0.5
	invincibility_timer.one_shot = true
	invincibility_timer.timeout.connect(_on_invincibility_timer_timeout)

func _physics_process(delta: float) -> void:
	# This check prevents ALL game logic from running in the editor
	if Engine.is_editor_hint():
		return

	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * UpgradeManager.get_stat_value("player_speed") * delta
	
	if direction != Vector2.ZERO:
		if not sfx_walk.playing:
			sfx_walk.pitch_scale = randf_range(0.8, 1.2)
			sfx_walk.play()
	else:
		if sfx_walk.playing:
			sfx_walk.stop()
	
	move_and_slide()
	
	# --- Light and Area Shrinking ---
	if timer and timer.wait_time > 0:
		# 1. Calculate the basic time ratio (1.0 -> 0.0)
		var time_ratio = clamp(timer.time_left / timer.wait_time, 0.0, 1.0)
		
		# 2. Apply a curve to make it shrink slower at the start
		# A value < 1.0 (e.g., 0.5) makes it ease-out. A value > 1.0 makes it ease-in.
		var curved_ratio = pow(time_ratio, 0.5)
		
		# 3. Use lerp() to set the final scale between your min and max values
		var current_scale = lerp(min_light_scale, max_light_scale, curved_ratio)
		player_point_light.scale = Vector2.ONE * current_scale
		
		# Also apply the curved ratio to the collision shape
		light_area_shape.shape.radius = max_collision_radius * curved_ratio
	
	update_animation(direction)
	queue_redraw()

func update_animation(direction: Vector2):
	if direction == Vector2.ZERO:
		match last_direction:
			"down": animated_sprite.play("idle")
			"up": animated_sprite.play("up.idle")
			"left": animated_sprite.play("left.idle")
			"right": animated_sprite.play("right.idle")
	else:
		if direction.x > 0:
			animated_sprite.play("right.run")
			last_direction = "right"
		elif direction.x < 0:
			animated_sprite.play("left.run")
			last_direction = "left"
		elif direction.y > 0:
			animated_sprite.play("down.run")
			last_direction = "down"
		elif direction.y < 0:
			animated_sprite.play("up.run")
			last_direction = "up"

func take_damage(amount: int):
	if is_invincible: return
	current_hearts -= amount
	is_invincible = true
	invincibility_timer.start()
	print("Player hit! Hearts remaining: ", current_hearts)
	if current_hearts <= 0:
		_die()
		
func _die():
	print("Player has died!")
	get_tree().change_scene_to_file("res://scenes/ui/ShopMenu.tscn")

func _on_invincibility_timer_timeout():
	is_invincible = false

func get_light_ratio() -> float:
	if timer and timer.wait_time > 0:
		return clamp(timer.time_left / timer.wait_time, 0.0, 1.0)
	return 0.0

func _on_light_area_body_entered(body):
	if body is EnemyCharacter:
		body.on_entered_light(self)

func _on_light_area_body_exited(body):
	if body is EnemyCharacter:
		body.on_exited_light()

#func _draw():
	#if light_area_shape:
		#draw_circle(Vector2.ZERO, light_area_shape.shape.radius, Color(0, 1, 1, 0.5))
