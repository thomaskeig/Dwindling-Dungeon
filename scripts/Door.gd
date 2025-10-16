@tool

extends Node2D

class_name Door

enum  DoorDirection{
	NORTH_SOUTH,
	EAST_WEST,
}

@export var uid: String = ""   # persists in .tscn

@onready var north_south: Node2D = $north_south
@onready var east_west: Node2D = $east_west
@onready var open_list: Array[Node2D] = [$north_south/open, $east_west/open]
@onready var closed_list: Array[Node2D] = [$east_west/closed, $north_south/closed]
@onready var flipped_list: Array[Node2D] = [$north_south/open/flipped, $east_west/open/flipped]
@onready var not_flipped_list: Array[Node2D] = [$east_west/open/not_flipped, $north_south/open/not_flipped]
@onready var north_south_collision_box: CollisionShape2D = $north_south/closed/StaticBody2D/north_south_collision_box
@onready var east_west_collision_box: CollisionShape2D = $east_west/closed/StaticBody2D/east_west_collision_box
@onready var sfx_door: AudioStreamPlayer = $sfx_door

var _initialised := false

func _ready() -> void:
	_initialised = true
	_sync_all()

@export var open = false:
	get:
		return open
	set(value):
		open = value
		if _initialised:
			_apply_open_state()
		
		
@export var direction = DoorDirection.NORTH_SOUTH:
	get:
		return direction
	set(value):
		direction = value
		if _initialised:
			_apply_direction_state()
		
		
@export var flip_open_direction= false:
	get:
		return flip_open_direction
	set(value):
		flip_open_direction = value
		if _initialised:
			_apply_flip_open_direction_state()
		
func open_door():
	open = true
	DoorManager.register_door_opened(uid)

func olose_door():
	open = false
	
func _check_collision():
	north_south_collision_box.set_deferred("disabled", true)
	east_west_collision_box.set_deferred("disabled", true)
	if !open:
		if direction == DoorDirection.NORTH_SOUTH:
			north_south_collision_box.set_deferred("disabled", false)
		else:
			east_west_collision_box.set_deferred("disabled", false)
		
func _apply_open_state():
	if open:
		for node in closed_list:
			node.hide()
		for node in open_list:
			node.show()
	else:
		for node in open_list:
			node.hide()
		for node in closed_list:
			node.show()
	_check_collision()

func _apply_direction_state():
	if direction == DoorDirection.NORTH_SOUTH:
		east_west.hide()
		north_south.show()
	else:
		north_south.hide()
		east_west.show()
	_check_collision()
	
func _apply_flip_open_direction_state():
	if flip_open_direction:
		for node in not_flipped_list:
			node.hide()
		for node in flipped_list:
			node.show()
	else:
		for node in flipped_list:
			node.hide()
		for node in not_flipped_list:
			node.show()
	
func _sync_all():
	_apply_open_state()
	_apply_direction_state()
	_apply_flip_open_direction_state()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		if not open:
			if KeyManager.can_afford(1):
				self.open_door()
				sfx_door.play()
				KeyManager.remove_key(1)
	
func get_UID() -> String:
	return uid
