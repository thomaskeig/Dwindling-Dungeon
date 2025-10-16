@tool
extends CharacterBody2D
class_name EnemyCharacter

# ... (all your other variables and functions are the same)
@onready var state_machine = $StateMachine
@onready var reaction_timer = $ReactionTimer
@onready var attack_timer = $AttackTimer

@onready var eye_light_left = $EyeLightLeft
@onready var eye_light_right = $EyeLightRight
@onready var blink_timer = $BlinkTimer


@export var min_attack_cooldown := 5.0
@export var max_attack_cooldown := 15.0
@export var aggro_radius := 600.0

@export var min_blink_interval := 4.0 # Min seconds the eyes are OFF
@export var max_blink_interval := 10.0 # Max seconds the eyes are OFF
@export var min_blinks := 2
@export var max_blinks := 5

var patrol_center: Vector2
var player_ref: PlayerCharacter = null
var player_in_light := false

func _ready():
	patrol_center = global_position
	reaction_timer.wait_time = 0.5
	reaction_timer.one_shot = true
	$AggroArea/CollisionShape2D.shape.radius = aggro_radius
	$AggroArea.body_entered.connect(_on_aggro_area_body_entered)
	$AggroArea.body_exited.connect(_on_aggro_area_body_exited)
	blink_timer.timeout.connect(_on_blink_timer_timeout)
	_start_blink_cycle() # Start the timer

func _physics_process(_delta):
	if player_ref and not attack_timer.is_stopped():
		var light_ratio = player_ref.get_light_ratio()
		attack_timer.wait_time = lerp(min_attack_cooldown, max_attack_cooldown, light_ratio)
	
	move_and_slide()
	queue_redraw()

func on_entered_light(player: PlayerCharacter):
	if state_machine.current_state.name == "EnemyAttack":
		return
	player_in_light = true
	reaction_timer.start()

func on_exited_light():
	player_in_light = false
	if player_ref:
		state_machine.on_child_transition(state_machine.current_state, "EnemyStalk")
	else:
		state_machine.on_child_transition(state_machine.current_state, "EnemyIdle")

func _on_aggro_area_body_entered(body):
	if body is PlayerCharacter:
		player_ref = body
		if state_machine.current_state.name == "EnemyIdle":
			state_machine.on_child_transition(state_machine.current_state, "EnemyStalk")
		attack_timer.start()

func _on_aggro_area_body_exited(body):
	if body is PlayerCharacter:
		player_ref = null
		attack_timer.stop()
		if not player_in_light:
			state_machine.on_child_transition(state_machine.current_state, "EnemyIdle")

func _on_reaction_timer_timeout():
	if player_in_light:
		state_machine.on_child_transition(state_machine.current_state, "EnemyFlee")

func _on_attack_timer_timeout():
	state_machine.on_child_transition(state_machine.current_state, "EnemyAttack")

#func _draw():

	#if aggro_radius and aggro_radius > 0:
		#draw_circle(Vector2.ZERO, aggro_radius, Color(1, 0, 0, 0.3))
		
func _start_blink_cycle():

	blink_timer.wait_time = randf_range(min_blink_interval, max_blink_interval)
	blink_timer.start()

func _on_blink_timer_timeout():
	# NEW: Get a random number of blinks for this specific burst
	var blinks_this_time = randi_range(min_blinks, max_blinks)
	
	# The loop now uses the random number
	for i in blinks_this_time:
		# Blink ON
		eye_light_left.show()
		eye_light_right.show()
		await get_tree().create_timer(1.3).timeout # How long eyes are visible

		# Blink OFF
		eye_light_left.hide()
		eye_light_right.hide()
		await get_tree().create_timer(0.2).timeout # The tiny pause between blinks
	
	# After the burst is finished, start the next long pause
	_start_blink_cycle()
