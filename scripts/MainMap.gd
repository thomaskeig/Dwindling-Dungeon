extends Node2D

var coins = preload("res://scenes/objects/Coins.tscn")

# Get a reference to the nodes when the scene is ready.
@onready var timer = $Timer
@onready var timer_label: Label = $UILayer/TimerLabel
@onready var player_character: PlayerCharacter = $PlayerCharacter
@onready var enemy_character: EnemyCharacter = $EnemyCharacter
@onready var sfx_spawn: AudioStreamPlayer = $sfx_spawn

func _ready():
	
	# Set timer to stat value
	timer.wait_time = UpgradeManager.get_stat_value("light_strength")
	timer.start()
	
	_open_doors()
	
	sfx_spawn.play()
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("menu"):
		get_tree().change_scene_to_file("res://scenes/ui/ShopMenu.tscn")
	
func _on_timer_timeout() -> void:
	print("Timer finished!")
	get_tree().change_scene_to_file("res://scenes/ui/ShopMenu.tscn")
	
	
func _open_doors():
	var nodes = get_tree().get_nodes_in_group("Doors")
	var doors: Array[Door] = []
	
	for node in nodes:
		if node is Door:
			doors.append(node)
			
	print(doors.size())
	
	for door in doors:
		if DoorManager.is_open(door.get_UID()):
			door.open_door()
